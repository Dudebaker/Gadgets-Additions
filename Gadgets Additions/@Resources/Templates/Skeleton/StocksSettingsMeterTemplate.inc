; MarketRepeat#
[MeterMarketRepeat#]
Meter=String
MeterStyle=StyleDefault | StyleDisabled | StyleFrameText
Text=#LANG_STOCKS_SETTINGS_STOCK# Repeat#
LeftMouseUpAction=[!TextEdit:Focus MeterMarketRepeat#Value]
MiddleMouseUpAction=[!WriteKeyValue Variables MarketRepeat# ".DJI" "#VarPath#"]#Regenerate#[!Refresh]

[MeterMarketRepeat#Value]
Meter=TextEdit
MeterStyle=StyleDefault | StyleDisabled | StyleFrameTextEdit | StyleFrameTextEditMediumLeft
MiddleMouseUpAction=[!WriteKeyValue Variables MarketRepeat# ".DJI" "#VarPath#"]#Regenerate#[!Refresh]
InitialText=#MarketRepeat##
OnSubmitAction=[!WriteKeyValue Variables MarketRepeat# "[$Input]" "#VarPath#"]#Regenerate#[!Refresh]
OnFocusAction=[!HideMeter MeterMarketRepeat#Help][!HideMeter MeterMarketRepeat#AlarmValue][!SetOption #CURRENTSECTION# X "([MeterSettingsMarketNamesFrame:X] + 3)"][!SetOption #CURRENTSECTION# W "(([MeterSettingsMarketNamesFrame:W]) - 8)"][!UpdateMeter #CURRENTSECTION#][!TextEdit:SelectAll][!Redraw]
OnDismissAction=[!SetOption #CURRENTSECTION# X ""][!SetOption #CURRENTSECTION# W ""][!TextEdit:Reset][!UpdateMeter #CURRENTSECTION#][!ShowMeter MeterMarketRepeat#Help][!ShowMeter MeterMarketRepeat#AlarmValue][!Redraw]

[MeterMarketRepeat#AlarmValue]
Meter=TextEdit
MeterStyle=StyleDefault | StyleDisabled | StyleFrameTextEdit | StyleFrameTextEditMedium
PlaceholderText=#LANG_SETTINGS_ALARM#
PlaceholderFontColor=170,170,170,255
ToolTipTitle=#LANG_SETTINGS_ALARM#
ToolTipText=#LANG_SETTINGS_ALARM_TOOLTIP_DESC#
ToolTipIcon=Info
MaxLength=40
MiddleMouseUpAction=[!SetOption MeasureAlarmInput String ""][!UpdateMeasure MeasureAlarmInput][!CommandMeasure MeasureAlarm "Set(Repeat#, 'MeasureAlarmInput')"]
OnSubmitAction=[!SetOption MeasureAlarmInput String "[$Input]"][!UpdateMeasure MeasureAlarmInput][!CommandMeasure MeasureAlarm "Set(Repeat#, 'MeasureAlarmInput')"]
OnDismissAction=[!CommandMeasure MeasureAlarm "Show()"]

; Help icons
[MeterMarketRepeat#Help]
Meter=SVG
MeterStyle=StyleDefault | StyleDisabled | StyleFrameHelp
X=([MeterMarketRepeat#:XW] + 4)
Y=([MeterMarketRepeat#:Y])
H=([MeterMarketRepeat#:H])
ToolTipTitle=#LANG_STOCKS_SETTINGS_STOCK_TOOLTIP_TITLE#
ToolTipText=#LANG_STOCKS_SETTINGS_STOCK_TOOLTIP_DESC#
