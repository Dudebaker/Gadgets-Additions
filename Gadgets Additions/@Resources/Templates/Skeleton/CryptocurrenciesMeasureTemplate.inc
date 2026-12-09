; MarketRepeat# Measures
[MeasureMarketRepeat#Name]
Measure=Plugin
Plugin=JsonParser
Group=CoinCapData
Source=[MeasureCoinCap]
Query=$.data[?(@.id == '#MarketRepeat##')].name
Logging=NoMatch:0,EmptySource:0
UpdateDivider=-1
DynamicVariables=1
Substitute="":"loading"

[MeasureMarketRepeat#Symbol]
Measure=Plugin
Plugin=JsonParser
Group=CoinCapData
Source=[MeasureCoinCap]
Query=$.data[?(@.id == '#MarketRepeat##')].symbol
Logging=NoMatch:0,EmptySource:0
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
Measure=Plugin
Plugin=JsonParser
Group=CoinCapData
Source=[MeasureCoinCap]
Query=$.data[?(@.id == '#MarketRepeat##')].priceUsd
Logging=NoMatch:0,EmptySource:0
UpdateDivider=-1
DynamicVariables=1
Substitute="":"0.00"

[MeasureMarketRepeat#PriceForScaling]
Measure=Calc
DynamicVariables=1
Formula=([MeasureMarketRepeat#Price])

[MeasureMarketRepeat#Change]
Measure=Plugin
Plugin=JsonParser
Group=CoinCapData
Source=[MeasureCoinCap]
Query=$.data[?(@.id == '#MarketRepeat##')].changePercent24Hr
Logging=NoMatch:0,EmptySource:0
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
Measure=Plugin
Plugin=JsonParser
Group=CoinCapData
Source=[MeasureCoinCap]
Query=$.data[?(@.id == '#MarketRepeat##')].volumeUsd24Hr
Logging=NoMatch:0,EmptySource:0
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
Measure=Plugin
Plugin=JsonParser
Group=CoinCapData
Source=[MeasureCoinCap]
Query=$.data[?(@.id == '#MarketRepeat##')].rank
Logging=NoMatch:0,EmptySource:0
UpdateDivider=-1
DynamicVariables=1
Substitute="null":"-","":"-"

[MeasureMarketRepeat#MarketCap]
Measure=Plugin
Plugin=JsonParser
Group=CoinCapData
Source=[MeasureCoinCap]
Query=$.data[?(@.id == '#MarketRepeat##')].marketCapUsd
Logging=NoMatch:0,EmptySource:0
UpdateDivider=-1
DynamicVariables=1
Substitute="null":"0","":"0"

[MeasureMarketRepeat#MarketCapCalc]
Measure=Calc
DynamicVariables=1
Formula=([MeasureMarketRepeat#MarketCap]/1000000000)

[MeasureMarketRepeat#Supply]
Measure=Plugin
Plugin=JsonParser
Group=CoinCapData
Source=[MeasureCoinCap]
Query=$.data[?(@.id == '#MarketRepeat##')].supply
Logging=NoMatch:0,EmptySource:0
UpdateDivider=-1
DynamicVariables=1
Substitute="null":"0","":"0"

[MeasureMarketRepeat#SupplyCalc]
Measure=Calc
DynamicVariables=1
Formula=([MeasureMarketRepeat#Supply]/1000000)

[MeasureMarketRepeat#MaxSupply]
Measure=Plugin
Plugin=JsonParser
Group=CoinCapData
Source=[MeasureCoinCap]
Query=$.data[?(@.id == '#MarketRepeat##')].maxSupply
Logging=NoMatch:0,EmptySource:0
UpdateDivider=-1
DynamicVariables=1
RegExpSubstitute=1
Substitute="^(null)?$":"-","^(\d+)\.\d*$":"\1"

[MeasureMarketRepeat#Vwap]
Measure=Plugin
Plugin=JsonParser
Group=CoinCapData
Source=[MeasureCoinCap]
Query=$.data[?(@.id == '#MarketRepeat##')].vwap24Hr
Logging=NoMatch:0,EmptySource:0
UpdateDivider=-1
DynamicVariables=1
Substitute="null":"0","":"0"

[MeasureMarketRepeat#VwapCalc]
Measure=Calc
DynamicVariables=1
Formula=([MeasureMarketRepeat#Vwap])

