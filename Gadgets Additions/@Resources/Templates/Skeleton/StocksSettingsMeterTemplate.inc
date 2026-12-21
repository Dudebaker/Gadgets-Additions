; MarketRepeat#
[MeterMarketRepeat#]
Meter=String
MeterStyle=StyleDefault | StyleDisabled | StyleFrameText
Text=#LANG_STOCKS_SETTINGS_STOCK# Repeat#
LeftMouseUpAction=[!TextEdit:Focus MeterMarketRepeat#Value]
MiddleMouseUpAction=[!WriteKeyValue Variables MarketRepeat# ".DJIA" "#VarPath#"]#Regenerate#[!Refresh]

[MeterMarketRepeat#Value]
Meter=TextEdit
MeterStyle=StyleDefault | StyleDisabled | StyleFrameTextEdit | StyleFrameTextEditMedium
MiddleMouseUpAction=[!WriteKeyValue Variables MarketRepeat# ".DJIA" "#VarPath#"]#Regenerate#[!Refresh]
InitialText=#MarketRepeat##
OnSubmitAction=[!WriteKeyValue Variables MarketRepeat# "[$Input]" "#VarPath#"]#Regenerate#[!Refresh]
OnFocusAction=[!HideMeter MeterMarketRepeat#Help][!SetOption #CURRENTSECTION# X "([MeterSettingsMarketNamesFrame:X] + 3)"][!SetOption #CURRENTSECTION# W "(([MeterSettingsMarketNamesFrame:W]) - 8)"][!UpdateMeter #CURRENTSECTION#][!TextEdit:SelectAll][!Redraw]
OnDismissAction=[!SetOption #CURRENTSECTION# X ""][!SetOption #CURRENTSECTION# W ""][!TextEdit:Reset][!UpdateMeter #CURRENTSECTION#][!ShowMeter MeterMarketRepeat#Help][!Redraw]

; Help icons
[MeterMarketRepeat#Help]
Meter=SVG
MeterStyle=StyleDefault | StyleDisabled | StyleFrameHelp
X=([MeterMarketRepeat#:XW] + 4)
Y=([MeterMarketRepeat#:Y])
H=([MeterMarketRepeat#:H])
ToolTipTitle=#LANG_STOCKS_SETTINGS_STOCK_TOOLTIP_TITLE#
ToolTipText=#LANG_STOCKS_SETTINGS_STOCK_TOOLTIP_DESC#
