[![Preview](Screenshots/overview.png)](Screenshots/overview.png)

# Gadgets Additions

**Additional gadgets inspired by the well-known AddGadgets.com Windows Sidebar gadgets and Orbmu2k's gadgets.**

This suite was created as addition to [SilverAzide's suite](https://github.com/SilverAzide/Gadgets) to complete the move of our beloved Addgadgets.com collection from Windows Sidebar-Gadgets to Rainmeter.
Since many things like power control or volume control were never covered by Addgadgets, Orbmu2k's gadgets were a great addition at the time, so some gadgets were also redone for the suite.

Over time, many more gadgets have been added to the suite which neither of these awesome collections ever had.

[![Download](https://img.shields.io/github/v/release/Dudebaker/Gadgets-Additions?logo=github&label=Click%20here%20to%20download&color=blueviolet&style=for-the-badge)](https://github.com/Dudebaker/Gadgets-Additions/releases/download/6.1.0/Gadgets.Additions_6.1.0.rmskin)

**Get help on the Rainmeter forums**

[![Rainmeter Forum](https://img.shields.io/badge/Rainmeter%20Forum-Gadgets%20Additions-2a6e9b?style=flat-square&logo=rainmeter&logoColor=2a6e9b&labelColor=f0f0f0)](https://forum.rainmeter.net/viewtopic.php?f=27&t=26610)

## Styling

You can choose between several different styles through the settings of the **launcher skin** to set it globally and customize some of the used colors:
* **Default:** Typical gradient styled background we know and love
* **Blurred Edges:** Colored Background (changeable) with blurred edges
* **Solid Color:** Colored Background (changeable)
* **Solid Accent:** Colored background, uses the defined Windows accent color (bright colors are darkened, so the texts stay readable)
* **Modern Gadgets:** Matches mostly the Modern Gadgets style by raiguard
* **Glass Blur:** Windows 7 styled blurred background (Aero)
* **Glass Acrylic:** Windows 10 styled blurred background

Each skin has a settings skin and **can be scaled individually for any resolution**.
The size of the Launcher and all settings windows can be set in the settings of the **launcher skin** (75 - 300 %).

Detailed descriptions for each setting can be found via tooltips, easily accessible by hovering the question mark icon next to the setting.

## Language

The suite has multi language support. Included languages: English, German, French, Spanish, Italian, Portuguese,
Dutch, Polish, Russian, Turkish, Japanese and Chinese (simplified). Choose the language in the settings of the **launcher skin**.

Numbers are shown with the decimal and thousands separators set in Windows.

The translations other than English and German were created with the help of AI. If you find a wrong or clumsy
translation, please open an issue or a pull request.

You can create your own languages by copying the existing files into an own folder and translating them.
The Launcher detects new language folders automatically (every folder in `@Resources\Languages` with a `Global.inc`,
up to 12 languages).

You can send me your files or create a pull-request on GitHub so the files will be added to the next version.

## Media Skins

**Media Control**

[![](Screenshots/media_control_1.png)](Screenshots/media_control_1.png)
[![](Screenshots/media_control_2.png)](Screenshots/media_control_2.png)
[![](Screenshots/media_control_3.png)](Screenshots/media_control_3.png)
[![](Screenshots/media_control_4.png)](Screenshots/media_control_4.png)
[![](Screenshots/media_control_5.png)](Screenshots/media_control_5.png)

* All in one Media Control with 3 different skins changeable via the context menu
* **Simple Media Control**:
  - Uses media-key-strokes to control the current local media player (works out of the box with more or less all local players)
* **Local Media Control**:
  - Shows metadata from a local media player and the cover-image if available, hover the skin to reveal the controls
  - The used player has to be set in the settings skin! (Windows, AIMP, CAD, iTunes, MediaMonkey, Spotify, Winamp, WMP)
  - "Windows" works with every app shown in the Windows media controls (Spotify, browsers, ...)
  - Not all features work with all players (more: [Rainmeter Documentation](https://docs.rainmeter.net/manual/measures/nowplaying/#playerlist))
* **Web Media Control**:
  - Shows metadata from a web media player and the cover-image if available, hover the skin to reveal the controls
  - A browser extension has to be installed! [Chrome](https://chromewebstore.google.com/detail/webnowplaying/jfakgfcdgpghbbefmdfjkbdlibjgnbli) [Firefox](https://addons.mozilla.org/en-US/firefox/addon/webnowplaying/)
  - Supported sites: Amazon Music, Deezer, Google Play Music, Pandora, Plex (Music), PocketCasts, Soundcloud, Spotify, Tidal, Twitch, Youtube, ...
  - Additionally the skin supports the Spotify Desktop App (including the cover, which does not work with the Local Media Control)
  - If Rainmeter crashes on start/refresh, the WebNowPlaying plugin cannot open its local web server: add `127.0.0.1` to the
    listen list (`netsh http add iplisten ipaddress=127.0.0.1` as admin) or deactivate the Web Media Control
* Shows Title progression in percent, time and background-bar
* The cover image can be undocked to an independent skin with a click on the icon located top left or with the context menu
* Volume control via mouse wheel



**Volume Control with multiple sound analyzers**

[![](Screenshots/volume_control_1.png)](Screenshots/volume_control_1.png)
[![](Screenshots/volume_control_2.png)](Screenshots/volume_control_2.png)
[![](Screenshots/volume_control_3.png)](Screenshots/volume_control_3.png)
[![](Screenshots/volume_control_4.png)](Screenshots/volume_control_4.png)
[![](Screenshots/volume_control_5.png)](Screenshots/volume_control_5.png)
[![](Screenshots/volume_control_6.png)](Screenshots/volume_control_6.png)
[![](Screenshots/volume_control_7.png)](Screenshots/volume_control_7.png)

* Shows the audio output of the default audio device
* The audio device name can be shown/hidden with the context menu
* Shows the Volume level in percent, volume bar and speaker-icon-change (icon size selectable)
* Level bars for the left and right channel with falling peak markers (can be turned off in the settings, also for the analyzers)
* The volume can be controlled via dragging or double-clicking the volume-bar or using the mouse wheel
* **Sound analyzers/visualizers are available in the context menu:**
  - Block Analyzer in multiple sizes (3x3, 5x5, 7x7, 9x9, 11x11, 15x15, 25x25), the blocks fade out slowly
  - Circle Analyzer: the bands as rays in green, yellow and red around a centre that pulses with the level
  - Histogram Analyzer: level history of the left and right channel as a wave in green, yellow and red with peak lines
  - Mirror Analyzer: bars in green, yellow and red mirrored at the centre line with peak dots
  - Spectrum Analyzer with 24 bars in green, yellow and red and falling peak bars
  - Surround Analyzer with 7.1 channel support and falling peak bars
* Many settings for fine-tuning the analyzers



## System Skins

**Console**

[![](Screenshots/console.png)](Screenshots/console.png)

* Run console commands



**Gallery**

[![](Screenshots/gallery.png)](Screenshots/gallery.png)

* Shows a random image out of a local folder



**HWiNFO Monitor**

[![](Screenshots/hwinfo_monitor.png)](Screenshots/hwinfo_monitor.png)
[![](Screenshots/hwinfo_monitor_sensors.png)](Screenshots/hwinfo_monitor_sensors.png)

* Shows an infinite amount of HWiNFO sensors ([HWiNFO](https://www.hwinfo.com/) required!)
* HowTo configure your sensors: [Rainmeter Documentation](https://docs.rainmeter.net/tips/hwinfo/)
* Sensor picker: lists all sensors shared by HWiNFO with their current value, a click assigns a sensor to an entry
* Limit per sensor: the entry turns red when the value is above or below it (e.g. **85**, **<500** or **<500 >2000**)
* The displayed name can be customized for each sensor individually or leave the name-variable blank to use the sensor-name returned by HWiNFO
* All colors can be customized
* Optional history line behind every sensor (last minutes)
* Hover a sensor to show its minimum, maximum and average value in a highlighted row (the title shows the legend)



**Keylocks**

[![](Screenshots/keylocks.png)](Screenshots/keylocks.png)
* Shows the lock status of Num Lock, Caps Lock and Scroll Lock



**Launcher**

[![](Screenshots/launcher.png)](Screenshots/launcher.png)
[![](Screenshots/update_checker.png)](Screenshots/update_checker.png)

* Lists all of my skins by category (System, Media, Markets, Web) with their icon and state (toggle switch)
* Shows a preview image of the skin under the mouse
* Easy way to open/close each skin – click anywhere on the row, the gear button or a right-click opens the settings of the skin
* Settings for the whole suite in an own settings skin:
  * Enable/Disable custom context menu suite wide
  * Language selection (dropdown, new language folders are detected automatically)
  * Select the style suite wide (radio buttons)
  * Change the used colors via RGBA values or ColorPicker
  * Size of the Launcher and all settings windows
  * Backup: save the settings of all skins in one file and restore them, e.g. on a new PC (the file contains your API keys, do not share it)
* Update window: checks GitHub every few hours and opens with the changes of the new version (download, remind me later, skip this version); can be turned off in the settings of the Launcher



**Notes**

[![](Screenshots/notes.png)](Screenshots/notes.png)

* Shows up to 5 notes with titles
* Notes are edited in place, also with several lines (Shift+Enter for a new line)



**Ping**

[![](Screenshots/ping.png)](Screenshots/ping.png)

* Shows a ping monitor for an infinite amount of destinations, works with any address/IP
* Click the start button to start/stop the monitoring of an entry
* Max, average and current latency in columns, downtime counter next to the address (turns red after a timeout)
* Latency graph which scales automatically
* Timeout (in seconds) and refresh rate can be set in the settings skin
* Logs timeouts to file (double-click the graph to open the file)



**Power Control**

[![](Screenshots/power_control.png)](Screenshots/power_control.png)

* Shows the current power plan



**Recycle Bin**

[![](Screenshots/recycle_bin.png)](Screenshots/recycle_bin.png)

* Shows the recycle bin in elements, size and trash-icon-change



**Search**

[![](Screenshots/search.png)](Screenshots/search.png)

* Shows a windows search bar
* As default the search is global but can be changed to only indexed files



**Shortcuts**

[![](Screenshots/shortcuts.png)](Screenshots/shortcuts.png)

* Shows up to 12 shortcuts for files and folders in a grid with 1-6 columns
* Selectable icon size and labels on/off, the skin width grows automatically
* Drag & drop files or folders onto the skin to add them, the icon is extracted automatically
* You can use any file and combine it with any icon
* The settings skin edits one shortcut at a time (switch with the arrows, add with **+**, remove with **-**), the **[Gen.]-Button** creates the icon out of the entered filepath\filename (ex.: C:\Windows\explorer.exe)



**Shutdown Control**

[![](Screenshots/shutdown_control.png)](Screenshots/shutdown_control.png)
[![](Screenshots/shutdown_control_options.png)](Screenshots/shutdown_control_options.png)

* Shows a shutdown control for
  - Shutdown
  - Restart
  - Lock
  - Log off
  - Suspend (sleep)
* A click on each button resizes the skin and shows the options
  - Do it now
  - Do it in 5 / 15 / 30 / 60 minutes or in a custom amount of minutes (countdown is shown)
  - Cancel



**System Info**

[![](Screenshots/system_info.png)](Screenshots/system_info.png)

* Shows information about the computer, logged-in user and OS:
  - Computer name
  - Domain-name/Workgroup-name and username
  - OS version, architecture (32/64bit) and build number with the update revision
  - Uptime, the tooltip shows when the computer was started
  - Optional: model or mainboard, CPU, graphics card, memory and BIOS version
* Shows a notice while Windows waits for a restart, e.g. after updates
* A click on a row copies its value
* Every row can be turned on or off in the settings skin



**To-Do**

[![](Screenshots/todo.png)](Screenshots/todo.png)

* Simple task list: type a task into the input field and press Enter to add it
* Click the box to tick a task off, click the text to edit it, the cross removes it
* Progress bar with counter, done tasks can be removed with one click
* Reorder tasks with the arrows shown on hover
* Due dates: end a task with @date (e.g. "Shopping @24.12."), overdue tasks are shown in red
* Width, scale, opacity and the progress bar can be changed in the settings skin



**Usage Monitor**

[![](Screenshots/usage_monitor_1.png)](Screenshots/usage_monitor_1.png)
[![](Screenshots/usage_monitor_2.png)](Screenshots/usage_monitor_2.png)
[![](Screenshots/usage_monitor_3.png)](Screenshots/usage_monitor_3.png)
[![](Screenshots/usage_monitor_4.png)](Screenshots/usage_monitor_4.png)
[![](Screenshots/usage_monitor_5.png)](Screenshots/usage_monitor_5.png)
[![](Screenshots/usage_monitor_6.png)](Screenshots/usage_monitor_6.png)
[![](Screenshots/usage_monitor_7.png)](Screenshots/usage_monitor_7.png)
[![](Screenshots/usage_monitor_8.png)](Screenshots/usage_monitor_8.png)

* Shows the current system-resource usage by the following categories (perfmon.exe counters):
  - CPU
  - RAM
  - GPU
  - VRAM
  - IO-READ
  - IO-WRITE
  - Custom
* Optional history line behind the totals (last minutes)
* The GPU/VRAM entries can be hidden via the context menu
* Each category can be clicked to open another skin which shows the top processes (infinite amount)
* Features:
  - Blacklist (ignore these processes)
  - Whitelist (monitor only these processes)
  - Enable/Disable grouping of process-instances
  - Process entries to show individually for each category
  - Enable/Disable colorizing the entries through all opened instances based on the process-name
  - Enable/Disable custom perfmon.exe counter
  - Settings for custom perfmon.exe counter (Name, Category, Counter, Percent, Append)



## Web Skins

**Earthquakes**

[![](Screenshots/earthquakes_1.png)](Screenshots/earthquakes_1.png)
[![](Screenshots/earthquakes_2.png)](Screenshots/earthquakes_2.png)

* Shows an infinite amount of earthquakes fetched from [EMSC-CSEM](https://www.emsc-csem.org/)
* As default there will be shown all earthquakes world-wide but this can be changed to a regional feed too!
* Use their configurator and copy the resulting Feed URL into the settings skin: [Configurator](https://www.seismicportal.eu/fdsn-wsevent.html)
* IMPORTANT: use json as format in the configurator!
* Each earthquake entry:
  - Distance calculation to a given position
  - Show specific magnitude and distance values in red color
  - Globe-Button to open another skin which shows an image of this earthquake which is zoom-able in/out 3 stages (globe, regional, local)
  - Maps-Button to open a browser with google maps on this position
  - Tooltip with time, magnitude (type), depth, distance, position, reporting agency and last update
  - Optional extra row (settings skin): position, reporting agency, magnitude type or last update
* Europe/World-Buttons to open links
* Miles/Kilometers can be set



**Gallery Unsplash**

[![](Screenshots/gallery_unsplash.png)](Screenshots/gallery_unsplash.png)

* Shows a random image from Unsplash



**Parcels**

[![](Screenshots/parcels.png)](Screenshots/parcels.png)

* Tracks your parcels via [parcelsapp.com](https://parcelsapp.com/) (most carriers worldwide)
* Enter tracking number and an optional name per parcel in the settings skin
* Shows status, last event, location and date, colored by status (delivered, in transit, pickup, returned)
* Click a parcel to open its tracking page
* **Requires API-Key!**
  - Get your key from: [https://parcelsapp.com/developers](https://parcelsapp.com/developers)
  - Refresh rate is at least 10 minutes to save API quota
* Set the destination country of your parcels in the settings (ISO code like AT/DE or English name), most carriers need it
* If a parcel can't be tracked the reason is shown (e.g. destination country required, carrier needs more data)



**RSS Reader**

[![](Screenshots/rss_reader.png)](Screenshots/rss_reader.png)

* Shows an infinite amount of entries of a RSS-feed (Default: BBC)
* Selectable number of title lines (1-3) and text lines (0-10), date can be hidden
* Tooltip with the full description, click opens the article



**Search Web**

[![](Screenshots/search_web.png)](Screenshots/search_web.png)

* Shows a web search bar
* As default the search is set to use google but can be changed to any other search engine



## Market Skins

**CryptoCurrencies - Binance**

[![](Screenshots/cryptocurrencies_binance.png)](Screenshots/cryptocurrencies_binance.png)

* Shows an infinite amount of cryptocurrencies fetched from the public [Binance](https://www.binance.com/) market data API
* Optional history line behind the prices (last 24 hours, collected while the skin is running)
* Price alarm per entry: the entry is highlighted when the price reaches the target (e.g. **>50000**, **<40000** or both)
* **No API key needed**, no credits – one small request per coin (default refresh every 60 seconds, minimum 10 seconds)
* Use the coin symbol as listed on Binance, e.g. BTC, ETH, SOL
* Default target currency in the settings (EUR, USDT, USDC, FDUSD, BTC, ETH, BNB, TRY, BRL, JPY, ...; USD = USDT)
* Each coin can use its own target currency: enter e.g. **BTC/USDT** or **ETH/BTC** as symbol
* Time span for change and volume selectable (1h / 24h / 7d)
* Hover a coin for high, low, open price and number of trades in the time span, click it to open the Binance trading page
* Pairs that don't exist on Binance are marked ("not on Binance")
* Shows coin icons and the target currency icon, color-change on rise/fall



**CryptoCurrencies - CoinCap**

[![](Screenshots/cryptocurrencies_coincap.png)](Screenshots/cryptocurrencies_coincap.png)

* Shows an infinite amount of cryptocurrencies fetched from [CoinCap.io](https://www.coincap.io/)
* Optional history line behind the prices (last 24 hours, collected while the skin is running)
* Price alarm per entry: the entry is highlighted when the price reaches the target (e.g. **>50000**, **<40000** or both)
* Use the coin-name out of the URL from [CoinCap.io](https://www.coincap.io/)
  - Examples: BTC use bitcoin, for BNB use binance-coin
  - Example URL: [https://coincap.io/assets/**bitcoin**](https://coincap.io/assets/bitcoin)
* Only USD as target is possible!
* **Requires API-Key!**
  - Get your key from: [https://pro.coincap.io/dashboard](https://pro.coincap.io/dashboard)
  - 2500 credits per month are free, you don't have to enter any payment details!
* Shows icons for From-/To-Currency
* Tooltip with rank, market cap, supply, max. supply and average price (24h)
* Optional extra row (settings skin): rank, market cap, supply or average price (24h)
* Color-change on rise/fall



**CryptoCurrencies - CoinMarketCap**

[![](Screenshots/cryptocurrencies_coinmarketcap.png)](Screenshots/cryptocurrencies_coinmarketcap.png)

* Alternative to the CoinCap skin, shows an infinite amount of cryptocurrencies fetched from [CoinMarketCap](https://coinmarketcap.com/)
* Optional history line behind the prices (last 24 hours, collected while the skin is running)
* Price alarm per entry: the entry is highlighted when the price reaches the target (e.g. **>50000**, **<40000** or both)
* Use the coin symbol, e.g. BTC, ETH, SOL
* Target currency selectable (e.g. EUR, USD, CHF), change shown for 1h / 24h / 7d
* All coins are fetched with one request per refresh (default every 15 minutes, minimum 5 minutes)
* **Requires API-Key!**
  - Get your free key from: [https://coinmarketcap.com/api/](https://coinmarketcap.com/api/)
  - The free Basic plan includes a monthly credit quota, one refresh costs one credit
* Shows coin icons and the target currency icon, click a coin to open its CoinMarketCap page
* Tooltip with rank, market cap, dominance, supply, max. supply and the change over 1h / 24h / 7d / 30d / 90d
* Optional extra row (settings skin): rank, market cap, dominance, supply or change (1h ... 90d)
* Color-change on rise/fall



**Currencies**

[![](Screenshots/currencies.png)](Screenshots/currencies.png)

* Shows an infinite amount of currencies fetched from [CNBC](https://www.cnbc.com/)
* Optional history line behind the prices (last 24 hours, collected while the skin is running)
* Price alarm per entry: the entry is highlighted when the price reaches the target (e.g. **>1.15**, **<1.05** or both)
* Use the symbol string out of the given URL from [CNBC](https://www.cnbc.com/)
  - Examples: USDEUR, GBP=, EUR=, JPY=, EURCH=
  - Example URL: [https://www.cnbc.com/quotes/?symbol=**USDEUR**](https://www.cnbc.com/quotes/?symbol=USDEUR)
* Shows icons for From-/To-Currency (bundled icons for all common fiat currencies)
* Tooltip with open, previous close, day range, 52 weeks and time of the last trade
* Optional extra row (settings skin): day range, open, previous close, 52 weeks or last trade
* Color-change on rise/fall



**Stocks**

[![](Screenshots/stocks.png)](Screenshots/stocks.png)

* Shows an infinite amount of stocks fetched from [CNBC](https://www.cnbc.com/)
* Optional history line behind the prices (last 24 hours, collected while the skin is running)
* Price alarm per entry: the entry is highlighted when the price reaches the target (e.g. **>200**, **<150** or both)
* Use the symbol string out of the given URL from [CNBC](https://www.cnbc.com/)
  - Examples: .DJI, DAX, GOOGL, MSFT, .SPX, @GC.1
  - Example URL: [https://www.cnbc.com/quotes/**.DJI**](https://www.cnbc.com/quotes/.DJI)
* Shows icons for the currency
* Tooltip with open, previous close, day range, 52 weeks, volume, market cap, P/E ratio, dividend yield and last trade
* Optional extra row (settings skin): day range, open, previous close, volume, 52 weeks, market cap, P/E, dividend yield or last trade
* Color-change on rise/fall
* Shown names can be overridden in the skin variables file



## Requirements
* [Rainmeter 5.0.1](https://www.rainmeter.net/) or later (64-bit Windows 10 1903 or later / Windows 11)
* [.NET Framework 4.5](https://www.microsoft.com/en-us/download/details.aspx?id=30653) or later
* Parcels uses Windows PowerShell 5.1 (included in Windows 10/11)
* HWiNFO Monitor requires [HWiNFO](https://www.hwinfo.com/) 7.02 or later with the sensors enabled for Gadget/Rainmeter reporting

For 32-bit Windows or Windows versions older than Windows 10 use [version 5.1.0](https://github.com/Dudebaker/Gadgets-Additions/releases/tag/5.1.0), the last one that runs with Rainmeter 4.5.



## Honorable mentions
* [SilverAzide](https://github.com/SilverAzide/) for the [Gadgets suite](https://github.com/SilverAzide/Gadgets)
* [Raiguard](https://github.com/raiguard/) for the [ModernGadgets suite](https://github.com/raiguard/ModernGadgets), the [ColorPickerPlus skin](https://github.com/raiguard/ColorPickerPlus) used by the launcher skin and the HWiNFO parsing code used by the HWiNFO Monitor skin
* [keifufu](https://github.com/keifufu/) for the [WebNowPlaying plugin](https://github.com/keifufu/WebNowPlaying-Rainmeter) used by the media control skin
* [TheAzack9](https://github.com/TheAzack9/) for the [FrostedGlass plugin](https://github.com/TheAzack9/FrostedGlass) used for the glass blur/acrylic backgrounds
* [jsmorley](https://github.com/jsmorley/) for the 
  - [ConfigActive plugin](https://github.com/jsmorley/ConfigActive) used by the launcher skin
  - [ImageSize plugin](https://forum.rainmeter.net/viewtopic.php?t=18822) used by the Earthquakes, Galleries and Media Control skins
  - [CursorColor plugin](https://forum.rainmeter.net/viewtopic.php?t=23375) used by the ColorPickerPlus skin
* [brianferguson](https://github.com/brianferguson/) for the 
  - [HotKey plugin](https://github.com/brianferguson/HotKey.dll) used by the Keylocks skin
  - [SysColor plugin](https://github.com/brianferguson/SysColor.dll) used for the accent color backgrounds
* [NirSoft](https://www.nirsoft.net/utils/nircmd.html) for NirCmd used by the ColorPickerPlus skin
* [eclectic-tech](https://github.com/eclectic-tech) for the [Template and Generator system](https://forum.rainmeter.net/viewtopic.php?p=175660#p175660)
* [pasnox](https://github.com/pasnox/) for the [oxygen-icons-package](https://github.com/pasnox/oxygen-icons-png) used through the whole suite

## License
[Creative Commons Attribution-Noncommercial-Share Alike 4.0 License](https://creativecommons.org/licenses/by-nc-sa/4.0/)

---

[![GitHub Downloads](https://img.shields.io/github/downloads/Dudebaker/Gadgets-Additions/total?logo=github&label=Downloads%20on%20GitHub&color=blue&style=for-the-badge)](https://github.com/Dudebaker/Gadgets-Additions/releases/latest)
[![DeviantArt Downloads](https://img.shields.io/badge/dynamic/json?logo=deviantart&label=Downloads%20on%20DeviantArt&color=05cc47&style=for-the-badge&query=%24.community.statistics._attributes.downloads&url=https%3A%2F%2Fbackend.deviantart.com%2Foembed%3Furl%3Dhttps%253A%252F%252Fwww.deviantart.com%252Fdudebaker%252Fart%252FGadgets-Additions-4-3-1-734942129%26format%3Djson)](http://fav.me/dc5kcz5)
