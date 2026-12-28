; MarketRepeat#
[MeterSettingsMarketRepeat#FrameSize]
Meter=String
MeterStyle=StyleDefault | StyleDisabled | StyleFrameSize
Text=#LANG_CRYPTOCURRENCIES_SETTINGS_CRYPTO# Repeat#

[MeterSettingsMarketRepeat#Frame]
Meter=Shape
MeterStyle=StyleDefault | StyleDisabled | StyleFrame
H=68

[MeterSettingsMarketRepeat#Title]
Meter=String
MeterStyle=StyleDefault | StyleDisabled | StyleFrameTitle
Text=#LANG_CRYPTOCURRENCIES_SETTINGS_CRYPTO# Repeat#

[MeterMarketRepeat#]
Meter=String
MeterStyle=StyleDefault | StyleDisabled | StyleFrameText
Text=#LANG_CRYPTOCURRENCIES_SETTINGS_CRYPTO#

[MeterMarketRepeat#Value]
Meter=TextEdit
MeterStyle=StyleDefault | StyleDisabled | StyleFrameTextEdit | StyleFrameTextEditMedium
MiddleMouseUpAction=[!WriteKeyValue Variables MarketRepeat# "bitcoin" "#VarPath#"]#Regenerate#[!Refresh]
InitialText=#MarketRepeat##
OnSubmitAction=[!WriteKeyValue Variables MarketRepeat# "[$Input]" "#VarPath#"]#Regenerate#[!Refresh]

[MeterMarketRepeat#NumOfDecimals]
Meter=String
MeterStyle=StyleDefault | StyleDisabled | StyleFrameText
Text=#LANG_SETTINGS_DECIMALS#

[MeterMarketRepeat#NumOfDecimalsValue]
Meter=TextEdit
MeterStyle=StyleDefault | StyleDisabled | StyleFrameTextEdit
MiddleMouseUpAction=[!WriteKeyValue Variables MarketRepeat#NumOfDecimals "2" "#VarPath#"][!RefreshGroup Cryptocurrencies][!Refresh]
InitialText=#MarketRepeat#NumOfDecimals#
InputFilter=Decimal
MaxLength=2
OnSubmitAction=[!WriteKeyValue Variables MarketRepeat#NumOfDecimals (Clamp((1[$Input]=1?#MarketRepeat#NumOfDecimals#:0[$Input]),0,10)) "#VarPath#"][!RefreshGroup Cryptocurrencies][!Refresh]
MouseScrollUpAction=[!WriteKeyValue Variables MarketRepeat#NumOfDecimals (Clamp((#MarketRepeat#NumOfDecimals#+1),0,10)) "#VarPath#"][!RefreshGroup Cryptocurrencies][!Refresh]
MouseScrollDownAction=[!WriteKeyValue Variables MarketRepeat#NumOfDecimals (Clamp((#MarketRepeat#NumOfDecimals#-1),0,10)) "#VarPath#"][!RefreshGroup Cryptocurrencies][!Refresh]

[MeterMarketRepeat#NumOfDecimalsPlus]
Meter=SVG
MeterStyle=StyleDefault | StyleMarketRepeat#NumOfDecimals
SVGImage=#@#Images\Buttons\add.svg
X=([MeterScaleValue:X] - 37)
Y=([MeterMarketRepeat#NumOfDecimalsValue:Y] + 2)
W=13
H=13
LeftMouseUpAction=[!WriteKeyValue Variables MarketRepeat#NumOfDecimals (Clamp((#MarketRepeat#NumOfDecimals#+1),0,10)) "#VarPath#"][!RefreshGroup Cryptocurrencies][!Refresh]
ToolTipText=#LANG_SETTINGS_INCREASE#

[MeterMarketRepeat#NumOfDecimalsMinus]
Meter=SVG
MeterStyle=StyleDefault | StyleMarketRepeat#NumOfDecimals
SVGImage=#@#Images\Buttons\remove.svg
X=([MeterScaleValue:X] - 19)
Y=([MeterMarketRepeat#NumOfDecimalsValue:Y] + 2)
W=13
H=13
LeftMouseUpAction=[!WriteKeyValue Variables MarketRepeat#NumOfDecimals (Clamp((#MarketRepeat#NumOfDecimals#-1),0,10)) "#VarPath#"][!RefreshGroup Cryptocurrencies][!Refresh]
ToolTipText=#LANG_SETTINGS_DECREASE#

[MeterMarketRepeat#AlarmTitle]
Meter=String
MeterStyle=StyleDefault | StyleDisabled | StyleFrameText
Text=#LANG_SETTINGS_ALARM#
LeftMouseUpAction=[!TextEdit:Focus MeterMarketRepeat#AlarmValue]

[MeterMarketRepeat#AlarmValue]
Meter=TextEdit
MeterStyle=StyleDefault | StyleDisabled | StyleFrameTextEdit | StyleFrameTextEditMedium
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
ToolTipTitle=#LANG_CRYPTOCURRENCIES_SETTINGS_CRYPTO_TOOLTIP_TITLE#
ToolTipText=#LANG_CRYPTOCURRENCIES_SETTINGS_CRYPTO_TOOLTIP_DESC#

[MeterMarketRepeat#NumOfDecimalsHelp]
Meter=SVG
MeterStyle=StyleDefault | StyleDisabled | StyleFrameHelp
X=([MeterMarketRepeat#NumOfDecimals:XW] + 4)
Y=([MeterMarketRepeat#NumOfDecimals:Y])
H=([MeterMarketRepeat#NumOfDecimals:H])
ToolTipTitle=#LANG_SETTINGS_DECIMALS_TOOLTIP_TITLE#
ToolTipText=#LANG_SETTINGS_DECIMALS_TOOLTIP_DESC#

[MeterMarketRepeat#AlarmHelp]
Meter=SVG
MeterStyle=StyleDefault | StyleDisabled | StyleFrameHelp
X=([MeterMarketRepeat#AlarmTitle:XW] + 4)
Y=([MeterMarketRepeat#AlarmTitle:Y])
H=([MeterMarketRepeat#AlarmTitle:H])
ToolTipTitle=#LANG_SETTINGS_ALARM#
ToolTipText=#LANG_SETTINGS_ALARM_TOOLTIP_DESC#