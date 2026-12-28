<#
    Backup.ps1 - Gadgets Additions, saves and restores the settings of all skins (Launcher > Settings)
    Save:    all files of @Resources\Variables go into one zip file, the place is chosen in a dialog
    Restore: only known variable files are read from the zip file, their values are merged into the current files,
             so settings added by a newer version keep their defaults. The current settings are saved before.
    Output (one line): SAVED | RESTORED | CANCEL | ERR|<message>
#>
param(
    [ValidateSet('Save', 'Restore')][string]$Action = 'Save',
    [string]$Variables = '',
    [string]$Version = '',
    [string]$Title = 'Gadgets Additions',
    [string]$Question = 'Replace the current settings?',
    [string]$Invalid = 'This file is not a backup of Gadgets Additions.',
    # Tests only: no dialogs, this file is used
    [string]$File = '',
    [string]$SafetyFolder = ''
)

$ErrorActionPreference = 'Stop'
try { [Console]::OutputEncoding = New-Object System.Text.UTF8Encoding($false) } catch { }
Add-Type -AssemblyName System.Windows.Forms, System.IO.Compression, System.IO.Compression.FileSystem

# Values that belong to the generated entries of the installed version, never restored
$internal = '^(Generate|Disabled|Template|SkinGeneration|\w+Generate(Measures|Meters|Styles)\w+)$'

function Get-VariableFiles { Get-ChildItem -LiteralPath $Variables -Filter *.inc -File | Where-Object { $_.Name -ne 'TemplateGenerators.inc' } }

function Save-Zip([string]$path) {
    if (Test-Path -LiteralPath $path) { Remove-Item -LiteralPath $path -Force }
    $zip = [IO.Compression.ZipFile]::Open($path, 'Create')
    try {
        foreach ($f in Get-VariableFiles) { [void][IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, $f.FullName, $f.Name) }
        $w = New-Object IO.StreamWriter($zip.CreateEntry('Gadgets Additions.txt').Open())
        $w.Write("Gadgets Additions $Version`r`nSettings of all skins, may contain API keys: do not share this file.`r`n")
        $w.Dispose()
    } finally { $zip.Dispose() }
}

function ConvertFrom-Raw([byte[]]$raw) {
    if ($raw.Length -ge 2 -and $raw[0] -eq 0xFF -and $raw[1] -eq 0xFE) { return @{ Text = [Text.Encoding]::Unicode.GetString($raw, 2, $raw.Length - 2); Encoding = [Text.Encoding]::Unicode } }
    if ($raw.Length -ge 3 -and $raw[0] -eq 0xEF -and $raw[1] -eq 0xBB -and $raw[2] -eq 0xBF) { return @{ Text = [Text.Encoding]::UTF8.GetString($raw, 3, $raw.Length - 3); Encoding = (New-Object Text.UTF8Encoding($true)) } }
    return @{ Text = [Text.Encoding]::UTF8.GetString($raw); Encoding = (New-Object Text.UTF8Encoding($false)) }
}

function Merge-File([string]$path, [string]$backup) {
    $values = @{}; $order = New-Object Collections.Generic.List[string]
    foreach ($line in $backup -split '\r?\n') {
        if ($line -match '^\s*([^;=\[\]\s][^=]*?)\s*=(.*)$' -and $Matches[1] -notmatch $internal) {
            if (-not $values.ContainsKey($Matches[1])) { $order.Add($Matches[1]); $values[$Matches[1]] = $Matches[2] }
        }
    }
    $current = ConvertFrom-Raw ([IO.File]::ReadAllBytes($path))
    $done = @{}; $generated = $current.Text -match '(?m)^Generate='
    $lines = foreach ($line in ($current.Text.TrimEnd() -split '\r?\n')) {
        if ($line -match '^\s*([^;=\[\]\s][^=]*?)\s*=') {
            $key = $Matches[1]
            # the entries are generated again when the skin is refreshed
            if ($generated -and ($key -eq 'Generate' -or $key -eq 'Disabled')) { "$key=1"; continue }
            if ($values.ContainsKey($key)) { $done[$key] = 1; $key + '=' + $values[$key]; continue }
        }
        $line
    }
    $lines = @($lines) + @($order | Where-Object { -not $done.ContainsKey($_) } | ForEach-Object { $_ + '=' + $values[$_] })
    [IO.File]::WriteAllText($path, (($lines -join "`r`n") + "`r`n"), $current.Encoding)
}

try {
    $documents = [Environment]::GetFolderPath('MyDocuments')
    if (-not $SafetyFolder) { $SafetyFolder = $documents }
    # The dialogs need a window in front, the script itself runs hidden
    $owner = New-Object Windows.Forms.Form -Property @{ TopMost = $true; ShowInTaskbar = $false }
    if ($Action -eq 'Save') {
        if (-not $File) {
            $d = New-Object Windows.Forms.SaveFileDialog -Property @{ Title = $Title; Filter = 'ZIP (*.zip)|*.zip'; DefaultExt = 'zip'; InitialDirectory = $documents; FileName = "Gadgets Additions Backup $(Get-Date -Format yyyy-MM-dd).zip" }
            if ($d.ShowDialog($owner) -ne 'OK') { 'CANCEL'; exit }
            $File = $d.FileName
        }
        Save-Zip $File
        'SAVED'; exit
    }
    $ask = -not $File
    if ($ask) {
        $d = New-Object Windows.Forms.OpenFileDialog -Property @{ Title = $Title; Filter = 'ZIP (*.zip)|*.zip'; InitialDirectory = $documents }
        if ($d.ShowDialog($owner) -ne 'OK') { 'CANCEL'; exit }
        $File = $d.FileName
    }
    $known = @{}; foreach ($f in Get-VariableFiles) { $known[$f.Name] = $f.FullName }
    $found = @{}
    $zip = [IO.Compression.ZipFile]::OpenRead($File)
    try {
        foreach ($e in $zip.Entries) {
            # only file names that exist here, never a path from the zip file
            if ($known.ContainsKey($e.FullName) -and $e.Length -lt 2MB) {
                $m = New-Object IO.MemoryStream; $s = $e.Open(); $s.CopyTo($m); $s.Dispose()
                $found[$e.FullName] = (ConvertFrom-Raw $m.ToArray()).Text
            }
        }
    } finally { $zip.Dispose() }
    if (-not $found.ContainsKey('GadgetsUI.inc')) {
        if ($ask) { [void][Windows.Forms.MessageBox]::Show($owner, $Invalid, $Title, 'OK', 'Warning') }
        'CANCEL'; exit
    }
    if ($ask -and [Windows.Forms.MessageBox]::Show($owner, $Question, $Title, 'YesNo', 'Question', 'Button2') -ne 'Yes') { 'CANCEL'; exit }
    Save-Zip (Join-Path $SafetyFolder "Gadgets Additions Backup $(Get-Date -Format 'yyyy-MM-dd HHmmss') (before restore).zip")
    foreach ($name in $found.Keys) { Merge-File $known[$name] $found[$name] }
    'RESTORED'
} catch { 'ERR|' + ($_.Exception.Message -replace '[\r\n|"]+', ' ') }
