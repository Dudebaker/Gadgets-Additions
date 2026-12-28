; SensorRepeat#
[MeasureSensorRepeat#Name]
Group=HWiNFO
Measure=Registry
RegHKey=HKEY_CURRENT_USER
RegKey=SOFTWARE\HWiNFO64\VSB
RegValue=Label#HWiNFOSensorRepeat#Index#
RegExpsubstitute=1
Substitute="^0$":"Not found"

[MeasureSensorRepeat#CheckExists]
Group=HWiNFO
Measure=String
String=[MeasureSensorRepeat#Name]
IfMatch=^Not found$
IfMatchAction=[!DisableMeasureGroup HWiNFOSensorRepeat#][!SetVariable SensorRepeat#MinValue "999999"][!SetVariable SensorRepeat#MaxValue "0"][!SetOption MeterSensorRepeat#Name FontColor "#HWiNFOWarnColor#"][!SetOption MeterSensorRepeat#Name Text "#LANG_HWINFOMONITOR_INDEX# #HWiNFOSensorRepeat#Index#: #LANG_HWINFOMONITOR_INDEX_MISSING#"][!SetOption MeterSensorRepeat#Value Text "-"][!SetOption MeterSensorRepeat#Hover ToolTipText "#LANG_HWINFOMONITOR_INDEX_MISSING_TOOLTIP#"][!SetOption MeterSensorRepeat#Hover MouseOverAction ""][!SetOption MeterSensorRepeat#Hover MouseLeaveAction ""][!Redraw]
IfNotMatchAction=[!EnableMeasureGroup HWiNFOSensorRepeat#][!SetOption MeterSensorRepeat#Name FontColor "#HWiNFOSensorRepeat#NameColor#"][!Redraw]
IfMatchMode=1
DynamicVariables=1

[MeasureSensorRepeat#NameOverride]
Group=HWiNFO|HWiNFOSensorRepeat#
Measure=String
String=#HWiNFOSensorRepeat#Name#
IfMatch=^$
IfMatchAction=[!SetOption MeterSensorRepeat#Name Text "[MeasureSensorRepeat#Name]:"][!DisableMeasure MeasureSensorRepeat#NameOverride]
IfNotMatchAction=[!SetOption MeterSensorRepeat#Name Text "#HWiNFOSensorRepeat#Name#:"][!DisableMeasure MeasureSensorRepeat#NameOverride]
IfMatchMode=1

[MeasureSensorRepeat#ValueCurrentRaw]
Group=HWiNFO|HWiNFOSensorRepeat#
Measure=Registry
RegHKey=HKEY_CURRENT_USER
RegKey=SOFTWARE\HWiNFO64\VSB
RegValue=ValueRaw#HWiNFOSensorRepeat#Index#
; HWiNFO writes the numbers with the separators set in HWiNFO/Windows, formulas need a point
RegExpSubstitute=1
Substitute="^(Yes|Ja)$":"1","^(No|Nein)$":"0","[.,](?=.*[.,])":"",",":"."

[MeasureSensorRepeat#ValueCurrentNumeric]
Group=HWiNFO|HWiNFOSensorRepeat#
Measure=Calc
Formula=[MeasureSensorRepeat#ValueCurrentRaw]
IfEqualValue=0
IfEqualAction=[!SetVariable SensorRepeat#MaxValue "0"][!SetVariable SensorRepeat#MinValue "999999"]
; Checked on every update (IfAbove/IfBelow would miss values rising or falling several times in a row)
IfCondition=MeasureSensorRepeat#ValueCurrentNumeric > #SensorRepeat#MaxValue#
IfTrueAction=[!SetVariable SensorRepeat#MaxValue [MeasureSensorRepeat#ValueCurrentNumeric:]]
IfCondition2=MeasureSensorRepeat#ValueCurrentNumeric < #SensorRepeat#MinValue#
IfTrueAction2=[!SetVariable SensorRepeat#MinValue [MeasureSensorRepeat#ValueCurrentNumeric:]]
IfConditionMode=1
DynamicVariables=1
Substitute=".":"[MeasureNumberDecimal]"

[MeasureSensorRepeat#Unit]
Group=HWiNFO|HWiNFOSensorRepeat#
Measure=Registry
RegHKey=HKEY_CURRENT_USER
RegKey=SOFTWARE\HWiNFO64\VSB
RegValue=Value#HWiNFOSensorRepeat#Index#
RegExpsubstitute=1
Substitute="^.* ":"","^-?[\d.,]+$":"","^(Yes|No|Ja|Nein)$":""

[MeasureSensorRepeat#ValueMin]
Group=HWiNFO|HWiNFOSensorRepeat#
Measure=Calc
Formula=#SensorRepeat#MinValue#
IfEqualValue=0
IfEqualAction=[!SetVariable SensorRepeat#MinValue [MeasureSensorRepeat#ValueCurrentNumeric:]]
DynamicVariables=1
Substitute=".":"[MeasureNumberDecimal]"

[MeasureSensorRepeat#ValueMax]
Group=HWiNFO|HWiNFOSensorRepeat#
Measure=Calc
Formula=#SensorRepeat#MaxValue#
DynamicVariables=1
Substitute=".":"[MeasureNumberDecimal]"

[MeasureSensorRepeat#ValueAverage]
Group=Ping1|HWiNFOSensorRepeat#
Measure=Script
ScriptFile=#@#Scripts/GetAverageValue.lua
MeasureName=MeasureSensorRepeat#ValueCurrentNumeric
ReturnDirectly=true
RoundValue=#HWiNFOSensorRepeat#Decimals#
Substitute=".":"[MeasureNumberDecimal]"
DynamicVariables=1