; MarketRepeat# Measures
[MeasureMarketRepeat#Name]
Measure=String
String=
CoinCapField=name
Group=CoinCapData
UpdateDivider=-1
DynamicVariables=1
Substitute="":"loading"

[MeasureMarketRepeat#Symbol]
Measure=String
String=
CoinCapField=symbol
Group=CoinCapData
UpdateDivider=-1
DynamicVariables=1
Substitute="":"generic"
IfMatch=^(?!generic$).+
IfMatchAction=[!SetVariable MarketRepeat#IconURL #URLIcon#[MeasureStringCase:Lower('[&MeasureMarketRepeat#Symbol]')]#URLIconPostfix#][!EnableMeasure MeasureMarketRepeat#Icon][!DisableMeasure MeasureMarketRepeat#Symbol]

[MeasureMarketRepeat#Icon]
Measure=WebParser
DynamicVariables=1
URL=#MarketRepeat#IconURL#
Download=1
Substitute="":"#@#Images\Backgrounds\downloading.png"
DownloadFile=MarketRepeat#.png
Disabled=1
UpdateRate=#RefreshRate#+1
UserAgent=#UserAgent#
FinishAction=[!UpdateMeter MeterMarketRepeat#BaseIcon][!Redraw][!DisableMeasure MeasureMarketRepeat#Icon]

[MeasureMarketRepeat#Price]
Measure=String
String=
CoinCapField=priceUsd
Group=CoinCapData
UpdateDivider=-1
DynamicVariables=1
Substitute="":"0.00"

[MeasureMarketRepeat#PriceForScaling]
Measure=Calc
DynamicVariables=1
Formula=([MeasureMarketRepeat#Price])

[MeasureMarketRepeat#Change]
Measure=String
String=
CoinCapField=changePercent24Hr
Group=CoinCapData
UpdateDivider=-1
DynamicVariables=1
Substitute="":"0"

[MeasureMarketRepeat#ChangeForScaling]
Measure=Calc
DynamicVariables=1
Formula=([MeasureMarketRepeat#Change])
IfBelowValue=0
IfBelowAction=[!SetOption MeterMarketRepeat#ChangePercentValue FontColor "#FontColorMarketDown#"][!SetOption MeterMarketRepeat#ChangeValue FontColor "#FontColorMarketDown#"][!Redraw]
IfAboveValue=0
IfAboveAction=[!SetOption MeterMarketRepeat#ChangePercentValue FontColor "#FontColorMarketUp#"][!SetOption MeterMarketRepeat#ChangeValue FontColor "#FontColorMarketUp#"][!Redraw]

[MeasureMarketRepeat#Volume]
Measure=String
String=
CoinCapField=volumeUsd24Hr
Group=CoinCapData
UpdateDivider=-1
DynamicVariables=1
Substitute="":"0.00"

[MeasureMarketRepeat#VolumeForScaling]
Measure=Calc
DynamicVariables=1
Formula=([MeasureMarketRepeat#Volume]/1000000)
Disabled=((#CountSection1# < 1) ? 1 : 0)

; Details for the tooltip and the extra row
[MeasureMarketRepeat#Rank]
Measure=String
String=
CoinCapField=rank
Group=CoinCapData
UpdateDivider=-1
DynamicVariables=1
Substitute="null":"-","":"-"

[MeasureMarketRepeat#MarketCap]
Measure=String
String=
CoinCapField=marketCapUsd
Group=CoinCapData
UpdateDivider=-1
DynamicVariables=1
Substitute="null":"0","":"0"

[MeasureMarketRepeat#MarketCapCalc]
Measure=Calc
DynamicVariables=1
Formula=([MeasureMarketRepeat#MarketCap]/1000000000)

[MeasureMarketRepeat#Supply]
Measure=String
String=
CoinCapField=supply
Group=CoinCapData
UpdateDivider=-1
DynamicVariables=1
Substitute="null":"0","":"0"

[MeasureMarketRepeat#SupplyCalc]
Measure=Calc
DynamicVariables=1
Formula=([MeasureMarketRepeat#Supply]/1000000)

[MeasureMarketRepeat#MaxSupply]
Measure=String
String=
CoinCapField=maxSupply
Group=CoinCapData
UpdateDivider=-1
DynamicVariables=1
RegExpSubstitute=1
Substitute="^(null)?$":"-","^(\d+)\.\d*$":"\1"

[MeasureMarketRepeat#Vwap]
Measure=String
String=
CoinCapField=vwap24Hr
Group=CoinCapData
UpdateDivider=-1
DynamicVariables=1
Substitute="null":"0","":"0"

[MeasureMarketRepeat#VwapCalc]
Measure=Calc
DynamicVariables=1
Formula=([MeasureMarketRepeat#Vwap])

