; MarketRepeat# Measures
; Entry without an ID: say so and do not load, therefore before the other measures
[MeasureMarketRepeat#Empty]
Measure=String
String=#MarketRepeat##
IfMatch=^\s*(#.*#)?\s*$
IfMatchAction=[!SetOption MeterMarketRepeat# MeasureName ""][!SetOption MeterMarketRepeat# Text "#LANG_ENTRY_EMPTY#"][!DisableMeasure MeasureMarketRepeat#][!UpdateMeter MeterMarketRepeat#][!Redraw]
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
DecodeCharacterReference=1
Substitute="":"#LANG_LOADING#"
FinishAction=[!EnableMeasure MeasureMarketRepeat#NameOverride][!UpdateMeasure MeasureMarketRepeat#NameOverride][!DisableMeasure MeasureMarketRepeat#Name]
UpdateRate=#RefreshRate#

[MeasureMarketRepeat#NameOverride]
Group=MarketRepeat#
Measure=String
String=#MarketRepeat#NameOverride#
IfMatch=^$
IfMatchAction=[!SetOption MeterMarketRepeat# Text "[MeasureMarketRepeat#Name]"][!DisableMeasure MeasureMarketRepeat#NameOverride]
IfNotMatchAction=[!SetOption MeterMarketRepeat# Text "#MarketRepeat#NameOverride#"][!DisableMeasure MeasureMarketRepeat#NameOverride]
IfMatchMode=1
OnUpdateAction=[!DisableMeasure MeasureMarketRepeat#NameOverride]
Disabled=1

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
Substitute="":"0.00","+":"","UNCH":"0.00"
UpdateRate=#RefreshRate#

[MeasureMarketRepeat#ChangePercent]
Measure=WebParser
URL=[MeasureMarketRepeat#]
StringIndex=1
RegExp=#RegExpChangePercent#
StringIndex2=1
Substitute="":"0.00","%":""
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

[MeasureMarketRepeat#Volume]
Measure=WebParser
URL=[MeasureMarketRepeat#]
StringIndex=1
RegExp=#RegExpVolume#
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

[MeasureMarketRepeat#MarketCap]
Measure=WebParser
URL=[MeasureMarketRepeat#]
StringIndex=1
RegExp=#RegExpMarketCap#
StringIndex2=1
DecodeCharacterReference=1
Substitute="":"-","\u002F":"/"
UpdateRate=#RefreshRate#

[MeasureMarketRepeat#PE]
Measure=WebParser
URL=[MeasureMarketRepeat#]
StringIndex=1
RegExp=#RegExpPE#
StringIndex2=1
DecodeCharacterReference=1
Substitute="":"-","\u002F":"/"
UpdateRate=#RefreshRate#

[MeasureMarketRepeat#DividendYield]
Measure=WebParser
URL=[MeasureMarketRepeat#]
StringIndex=1
RegExp=#RegExpDividendYield#
StringIndex2=1
DecodeCharacterReference=1
Substitute="":"-","\u002F":"/"
UpdateRate=#RefreshRate#

[MeasureMarketRepeat#Exchange]
Measure=WebParser
URL=[MeasureMarketRepeat#]
StringIndex=1
RegExp=#RegExpExchange#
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

[MeasureMarketRepeat#Currency]
Measure=WebParser
URL=[MeasureMarketRepeat#]
StringIndex=1
RegExp=#RegExpCurrency#
StringIndex2=1
UpdateRate=#RefreshRate#
FinishAction=[!SetVariable MarketRepeat#IconURL [MeasureCurrencyIcon:Url('[&MeasureMarketRepeat#Currency]')]][!EnableMeasure MeasureMarketRepeat#Icon][!DisableMeasure MeasureMarketRepeat#Currency]

[MeasureMarketRepeat#Icon]
Measure=WebParser
DynamicVariables=1
URL=#MarketRepeat#IconURL#
Download=1
Substitute="":"#@#Images\Backgrounds\downloading.png"
DownloadFile=MarketRepeat#Base.png
Disabled=1
UpdateRate=#RefreshRate#+1
UserAgent=#UserAgent#
FinishAction=[!UpdateMeter MeterMarketRepeat#Icon][!Redraw][!DisableMeasure MeasureMarketRepeat#Icon]
OnDownloadErrorAction=[!SetOption MeterMarketRepeat#Icon MeasureName MeasureMarketGenericIcon][!UpdateMeter MeterMarketRepeat#Icon][!Redraw][!DisableMeasure MeasureMarketRepeat#Icon]
