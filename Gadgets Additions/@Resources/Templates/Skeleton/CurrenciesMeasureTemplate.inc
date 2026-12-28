; MarketRepeat# Measures
; Entry without an ID: say so and do not load, therefore before the other measures
[MeasureMarketRepeat#Empty]
Measure=String
String=#MarketRepeat##
IfMatch=^\s*(#.*#)?\s*$
IfMatchAction=[!SetOption MeterMarketRepeat#Name MeasureName ""][!SetOption MeterMarketRepeat#Name Text "#LANG_ENTRY_EMPTY#"][!DisableMeasure MeasureMarketRepeat#][!UpdateMeter MeterMarketRepeat#Name][!Redraw]
UpdateDivider=-1

[MeasureMarketRepeat#]
Measure=WebParser
DynamicVariables=1
URL=#URLPrefix##MarketRepeat##
UserAgent=#UserAgent#
Header=Accept: text/html
Header2=Accept_Encoding: gzip, deflate, br
Header3=Accept_Language: en-US
Header4=Connection: close
Header5=Dnt: 1
Header6=Host: www.CNBC.com
Header7=Referer: https://wwww.google.com
RegExp=#RegExpMarket#
UpdateRate=#RefreshRate#
Disabled=#Disabled#
FinishAction=[!UpdateMeasure MeasureLastUpdate]

[MeasureMarketRepeat#Name]
Measure=WebParser
URL=[MeasureMarketRepeat#]
StringIndex=1
RegExp=#RegExpName#
StringIndex2=1
Substitute="":"#LANG_LOADING#","\u002F":" / "
UpdateRate=#RefreshRate#

[MeasureMarketRepeat#CurrencyBase]
Measure=WebParser
URL=[MeasureMarketRepeat#]
StringIndex=1
RegExp=#RegExpFrom#
StringIndex2=1
Substitute="":"generic"
UpdateRate=#RefreshRate#
FinishAction=[!SetVariable MarketRepeat#IconBaseURL [MeasureCurrencyIcon:Url('[&MeasureMarketRepeat#CurrencyBase]')]][!EnableMeasure MeasureMarketRepeat#IconBase][!DisableMeasure MeasureMarketRepeat#CurrencyBase]

[MeasureMarketRepeat#IconBase]
Measure=WebParser
DynamicVariables=1
URL=#MarketRepeat#IconBaseURL#
Download=1
Substitute="":"#@#Images\Backgrounds\downloading.png"
DownloadFile=MarketRepeat#Base.png
Disabled=1
UpdateRate=#RefreshRate#+1
UserAgent=#UserAgent#
FinishAction=[!UpdateMeter MeterMarketRepeat#IconBase][!Redraw][!DisableMeasure MeasureMarketRepeat#IconBase]
OnDownloadErrorAction=[!SetOption MeterMarketRepeat#IconBase MeasureName MeasureMarketGenericIcon][!UpdateMeter MeterMarketRepeat#IconBase][!Redraw][!DisableMeasure MeasureMarketRepeat#IconBase]

[MeasureMarketRepeat#CurrencyTarget]
Measure=WebParser
URL=[MeasureMarketRepeat#]
StringIndex=1
RegExp=#RegExpTo#
StringIndex2=1
UpdateRate=#RefreshRate#
FinishAction=[!SetVariable MarketRepeat#IconTargetURL [MeasureCurrencyIcon:Url('[&MeasureMarketRepeat#CurrencyTarget]')]][!EnableMeasure MeasureMarketRepeat#IconTarget][!DisableMeasure MeasureMarketRepeat#CurrencyTarget]

[MeasureMarketRepeat#IconTarget]
Measure=WebParser
DynamicVariables=1
URL=#MarketRepeat#IconTargetURL#
Download=1
Substitute="":"#@#Images\Backgrounds\downloading.png"
DownloadFile=MarketRepeat#Target.png
Disabled=1
UpdateRate=#RefreshRate#+1
UserAgent=#UserAgent#
FinishAction=[!UpdateMeter MeterMarketRepeat#IconTarget][!Redraw][!DisableMeasure MeasureMarketRepeat#IconTarget]
OnDownloadErrorAction=[!SetOption MeterMarketRepeat#IconTarget MeasureName MeasureMarketGenericIcon][!UpdateMeter MeterMarketRepeat#IconTarget][!Redraw][!DisableMeasure MeasureMarketRepeat#IconTarget]

; Details for the tooltip and the extra row
[MeasureMarketRepeat#Open]
Measure=WebParser
URL=[MeasureMarketRepeat#]
StringIndex=1
RegExp=#RegExpOpen#
StringIndex2=1
DecodeCharacterReference=1
Substitute="":"-","\u002F":"/"
UpdateRate=#RefreshRate#

[MeasureMarketRepeat#High]
Measure=WebParser
URL=[MeasureMarketRepeat#]
StringIndex=1
RegExp=#RegExpHigh#
StringIndex2=1
DecodeCharacterReference=1
Substitute="":"-","\u002F":"/"
UpdateRate=#RefreshRate#

[MeasureMarketRepeat#Low]
Measure=WebParser
URL=[MeasureMarketRepeat#]
StringIndex=1
RegExp=#RegExpLow#
StringIndex2=1
DecodeCharacterReference=1
Substitute="":"-","\u002F":"/"
UpdateRate=#RefreshRate#

[MeasureMarketRepeat#PrevClose]
Measure=WebParser
URL=[MeasureMarketRepeat#]
StringIndex=1
RegExp=#RegExpPrevClose#
StringIndex2=1
DecodeCharacterReference=1
Substitute="":"-","\u002F":"/"
UpdateRate=#RefreshRate#

[MeasureMarketRepeat#YearHigh]
Measure=WebParser
URL=[MeasureMarketRepeat#]
StringIndex=1
RegExp=#RegExpYearHigh#
StringIndex2=1
DecodeCharacterReference=1
Substitute="":"-","\u002F":"/"
UpdateRate=#RefreshRate#

[MeasureMarketRepeat#YearLow]
Measure=WebParser
URL=[MeasureMarketRepeat#]
StringIndex=1
RegExp=#RegExpYearLow#
StringIndex2=1
DecodeCharacterReference=1
Substitute="":"-","\u002F":"/"
UpdateRate=#RefreshRate#

[MeasureMarketRepeat#Time]
Measure=WebParser
URL=[MeasureMarketRepeat#]
StringIndex=1
RegExp=#RegExpTime#
StringIndex2=1
DecodeCharacterReference=1
Substitute="":"-","\u002F":"/"
UpdateRate=#RefreshRate#

[MeasureMarketRepeat#Price]
Measure=WebParser
URL=[MeasureMarketRepeat#]
StringIndex=1
RegExp=#RegExpPrice#
StringIndex2=1
Substitute="":"0.00"
UpdateRate=#RefreshRate#

[MeasureMarketRepeat#Change]
Measure=WebParser
URL=[MeasureMarketRepeat#]
StringIndex=1
RegExp=#RegExpChange#
StringIndex2=1
Substitute="UNCH":"","":"0.00","+":""
UpdateRate=#RefreshRate#

[MeasureMarketRepeat#ChangePercent]
Measure=WebParser
URL=[MeasureMarketRepeat#]
StringIndex=1
RegExp=#RegExpChangePercent#
StringIndex2=1
Substitute="UNCH":"","":"0.00","%":""
UpdateRate=#RefreshRate#

[MeasureMarketRepeat#ChangePercentForScaling]
Measure=Calc
Formula=MeasureMarketRepeat#ChangePercent
IfBelowValue=0
IfBelowAction=[!SetOption MeterMarketRepeat#ChangeValue FontColor "#FontColorMarketDown#"][!Redraw]
IfAboveValue=0
IfAboveAction=[!SetOption MeterMarketRepeat#ChangeValue FontColor "#FontColorMarketUp#"][!Redraw]
Substitute=".":"[MeasureNumberDecimal]"
DynamicVariables=1
