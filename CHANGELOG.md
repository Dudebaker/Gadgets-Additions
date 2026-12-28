# Changelog

## 6.1.0 (2026-12-28)

**General:**
- [NEW] Added scaling for the launcher and the settings skins
- [NEW] Added backup and restore for the settings (launcher settings)
- [TWEAK] Numbers now use the decimal and thousands separators from Windows
- [TWEAK] Changed the frames in the launcher, notes and settings skins
- [FIX] Entries were missing after an update if the count was changed before
- [FIX] Empty number fields in the settings broke the skin
- [FIX] Some texts in the settings skins were cut off or overlapped
- [FIX] Added some missing translations

**CryptoCurrencies, Currencies, Stocks:**
- [NEW] Added price alarm for each entry
- [FIX] Updated RegExp for new website source-code (Currencies, Stocks)
- [FIX] Minus sign was missing on falling prices (Currencies, Stocks)
- [FIX] Source overlapped the last entry

**Earthquakes:**
- [FIX] Europe/world icons overlapped the last entry
- [FIX] URL couldn't be changed in the settings

**HWiNFO Monitor:**
- [NEW] Added history line for each sensor
- [NEW] Added limits for each sensor, the entry turns red if exceeded
- [REMOVED] "Display Sensors", use "Select sensors" instead
- [FIX] Showed wrong values if HWiNFO uses a comma as decimal separator
- [FIX] Min and max values were sometimes wrong

**Launcher:**
- [NEW] Skins are now grouped by category and have a preview image and a settings button
- [TWEAK] Moved the settings to an own skin

**Media Control:**
- [FIX] Like/dislike only worked with the english website

**Notes:**
- [TWEAK] Notes are now empty by default

**Ping:**
- [FIX] Entries overlapped after a new installation

**Shutdown Control:**
- [TWEAK] Changed the minutes input so it's visible that it can be clicked

**System Info:**
- [NEW] Added uptime and a notice if a restart is pending
- [NEW] Added optional rows for model, CPU, GPU, RAM and BIOS
- [NEW] Added copy value on click
- [FIX] Showed the wrong build number

**To-Do:**
- [FIX] Cyrillic, Chinese and Japanese texts were broken after moving or removing an entry

**Usage Monitor:**
- [NEW] Added history lines
- [FIX] Top CPU showed the same value for all processes

**Volume Control:**
- [FIX] Peak markers couldn't be turned off

## 6.0.0 (2026-12-21)

**General:**
- [NEW] Changed all input fields to the new Rainmeter 5 text fields
- [NEW] Changed most icons to SVG
- [NEW] Added refresh button to all web skins
- [NEW] Added help icons and toggle switches to the settings skins
- [NEW] Added mouse wheel support for number fields
- [TWEAK] Requires Rainmeter 5.0.1 or later (64-bit only)
- [REMOVED] JsonParser and Mouse plugin since Rainmeter 5 can do the same
- [FIX] Long values were cut off in the input fields

**CryptoCurrencies, Currencies, Stocks:**
- [NEW] Added history line for the last 24 hours
- [NEW] API and connection errors are now shown in the skin

**Gallery:**
- [NEW] Added hint if there are no images in the folder

**HWiNFO Monitor:**
- [NEW] Added sensor selection, no need to look up the index anymore
- [TWEAK] Redone the min, max and average view
- [FIX] Last sensor was cut off

**Launcher:**
- [NEW] Added update window which shows the changes of the new version

**Media Control:**
- [NEW] Added support for all players which use the Windows media controls
- [FIX] Tidal logo was not shown

**Notes:**
- [NEW] Notes can now have multiple lines
- [FIX] Title of note 5 couldn't be edited

**Power Control:**
- [TWEAK] Changed the icons of the power plans

**RSS Reader:**
- [NEW] Added settings for the number of title and text lines
- [REMOVED] Height setting, it's now calculated

**Shortcuts:**
- [NEW] Redone the skin, up to 12 shortcuts in a grid
- [NEW] Added drag & drop for files and folders

**To-Do:**
- [NEW] Added skin for tasks with due dates

**Volume Control:**
- [NEW] Added circle, mirror and spectrum analyzer
- [NEW] Redone the histogram, surround and block analyzer
- [NEW] Added peak markers

## 5.1.0 (2026-12-07)

**General:**
- [NEW] Added 10 new languages: French, Spanish, Italian, Portuguese, Dutch, Polish, Russian, Turkish, Japanese and Chinese (simplified)
- [TWEAK] Requires Rainmeter 4.5.28 or later
- [FIX] Entries overlapped if the skin was scaled
- [FIX] A CoinCap API key and personal folder paths were shipped with 5.0.0

**BOINCstats:**
- [REMOVED] All BOINCstats skins

**CryptoCurrencies - Binance:**
- [NEW] Added skin for Binance (no API key needed)

**CryptoCurrencies - CoinCap:**
- [TWEAK] Uses now only one API request for all coins

**CryptoCurrencies - CoinMarketCap:**
- [NEW] Added again since there are free API keys

**CryptoCurrencies, Currencies, Earthquakes, Stocks:**
- [NEW] Added tooltips with more details
- [NEW] Added optional extra row

**Launcher:**
- [NEW] Redone the skin list
- [FIX] Changing the language back didn't work

**Parcels:**
- [NEW] Track parcels with parcelsapp.com (needs a free API key)

**Ping:**
- [TWEAK] Redone the layout
- [FIX] Ping didn't work at all

**RSS Reader Alternative:**
- [REMOVED] Reddit doesn't allow it anymore, use the RSS Reader for other feeds

**Shutdown Control:**
- [NEW] Added presets and countdown
- [FIX] Minutes input and buttons didn't work

**Volume Control:**
- [TWEAK] Better performance of the Block Analyzer

## [5.0.0](https://github.com/Dudebaker/Gadgets-Additions/releases/tag/5.0.0) (2025-07-12)

**General:**
- [NEW] Added multi language support, English & German included
- [NEW] You can create your own languages by copying the existing files in an own folder and translate them
- [NEW] Your custom settings will from now on not be overridden!

**Cryptocurrencies:**
- [NEW] Infinite entries by a templating system
- [TWEAK] Images will be downloaded automatically instead of shipping them

**Currencies:**
- [NEW] Infinite entries by a templating system
- [TWEAK] Images will be downloaded automatically instead of shipping them
- [TWEAK] Show the name of the parsed page instead of BASE/TARGET since sometimes this information does not exist

**Earthquakes:**
- [NEW] Infinite entries by a templating system
- [REMOVED] Skins for the europe/world images since the provider does not deliver them anymore, there is a link in place instead

**HWiNFO Monitor:**
- [NEW] Infinite entries by a templating system

**Ping:**
- [NEW] Infinite entries by a templating system

**RSS Reader:**
- [NEW] Infinite entries by a templating system

**RSS Reader Alternative:**
- [NEW] Infinite entries by a templating system

**Stocks:**
- [NEW] Infinite entries by a templating system
- [NEW] Images for the currencies will be shown

**Usage Monitor:**
- [NEW] Top views can have now infinite entries by a templating system

## [4.5.2](https://github.com/Dudebaker/Gadgets-Additions/releases/tag/4.5.2) (2025-04-22)

**Cryptocurrencies:**
- [TWEAK] Modified for API version 3. Needs now an API key which you can get from https://pro.coincap.io/dashboard

## [4.5.1](https://github.com/Dudebaker/Gadgets-Additions/releases/tag/4.5.1) (2024-04-14)

**General:**
- [TWEAK] Changed the design to use the same rounded corners like the Gadgets suite since v7.3.0
- [TWEAK] Changed image in installer

**Launcher:**
- [TWEAK] Changed url for update-checker to GitHub

**Web Media Control:**
- [FIX] The player icon was not shown on the undocked skin and cover for YouTube

## [4.5.0](https://github.com/Dudebaker/Gadgets-Additions/releases/tag/4.5.0) (2024-04-13)

**General:**
- [TWEAK] Updated SysColor plugin to v2.0.0

**Cryptocurrencies:**
- [REMOVED] Cryptonator alternative skin
- [REMOVED] CoinGecko skin
- [NEW] CoinCap.io skin
- [TWEAK] Updated icons

**Earthquakes:**
- [FIX] Converted to new API
- [FIX] Use iris.edu for images

**Gallery Instagram:**
- [REMOVED] Not possible without free API - no alternative

**GridcoinStats:**
- [REMOVED] Not using it anymore

**System Info:**
- [NEW] Added OS version

**Web Media Control:**
- [TWEAK] Added new icons
- [TWEAK] Updated WebNowPlaying plugin to v2.0.7

## [4.4.0](https://github.com/Dudebaker/Gadgets-Additions/releases/tag/4.4.0) (2022-01-27)

**General:**
- [TWEAK] Useragent for Webparsers now globally set in the global configuration file
- [REMOVED] GPU Load skin since you can achieve the same with the HWiNFO Monitor

**Currencies:**
- [FIX] Fixed Url (thanks scott3k35!)

**Cryptocurrencies:**
- [NEW] Added as main source now CoinGecko where you even can change the timespan for the change-value
- [NEW] The cryptonator version stays in place as alternative (accessible via context menu)

**GridcoinStats:**
- [FIX] Updated RegExp for new website source-code

**HWiNFO Monitor:**
- [TWEAK] Uses now the new method to assign the sensors like all other skins (no shared memory viewer required)

**Media Control:**
- [TWEAK] Updated WebNowPlaying plugin to v0.5

**Stocks:**
- [NEW] Added function to be able to override the shown names (check the settings-file of the stocks skin)

## [4.3.1](https://github.com/Dudebaker/Gadgets-Additions/releases/tag/4.3.1) (2021-01-30)

**Currencies:**
- [TWEAK] If the from/to currency cannot be parsed correctly, now only the value will be shown

**GridcoinStats:**
- [FIX] Updated to new website-design and removed some now non-existing functions (RAC/MAG/history images)

## [4.3.0](https://github.com/Dudebaker/Gadgets-Additions/releases/tag/4.3.0) (2021-01-24)

**Console:**
- [NEW] Run console commands

**Currencies:**
- [FIX] Updated RegExp for new website source-code
- [FIX] Added Webparser headers (thx Modarsius!)

**Earthquakes:**
- [FIX] Views ignored width setting

**Gallery Web:**
- [REMOVED] The website desktoppr.co doesn't exist anymore (alternatives are Gallery Unsplash and Instagram)

**Media Control with Cover:**
- [FIX] Scaling didn't work properly

**Ping Monitor:**
- [NEW] Added timeout logging to file

**Shortcuts:**
- [FIX] Fixed Args value to be able to use Path for explorer

**Stocks:**
- [FIX] Updated RegExp for new website source-code
- [FIX] Added Webparser headers (thx Modarsius!)

**Usage Monitor:**
- [FIX] Entries 9 and 10 showed false values

**Web Media Control with Cover:**
- [FIX] Scaling didn't work properly

## [4.2.0](https://github.com/Dudebaker/Gadgets-Additions/releases/tag/4.2.0) (2021-01-09)

**General:**
- Settings skins: added checkboxes, redone radiobuttons, added increase/decrease buttons, added some clamps (not everywhere) to avoid useless values
- Added UserAgents to all Webparser measures
- Redone add/remove button logic (no measures)

**BOINCstats:**
- [FIX] Skin was broken through the new website-design

**Currencies:**
- [FIX] Regex sometimes results in an error through slightly different site constructions

**Cryptocurrencies:**
- [REMOVED] CoinMarketCap API skin since it's now only available with API keys

**HWiNFO Monitor & GPU Load:**
- [TWEAK] The min, max and average values are now colored individually

**Launcher:**
- [NEW] Skin-suite update checker, if there's an update available a message including current version and latest version tooltip will appear
- The title color of all skins can now be changed

**Ping with DNSlookup:**
- [FIX] Context menu entries on DNSlookup view didn't work

**Web Media Control:**
- [CHANGE] The spicetify Rainmeter skin is now incompatible with the latest Spotify version, luckily the same creator made another workaround to which the context menu entry now points

## [4.1.0](https://github.com/Dudebaker/Gadgets-Additions/releases/tag/4.1.0) (2019-08-15)

**General:**
- [NEW] GPU Load skin for up to 21 completely individual HWiNFO sensors
- [NEW] HWiNFO Monitor skin for up to 20 HWiNFO sensors (6 completely individual, rest hardcoded naming)

**Currencies & Cryptocurrencies:**
- Updated icons to v0.16 (now 438)

**Gallery Instagram & Unsplash:**
- Added individual icons for both

**Ping:**
- [NEW] Ping skin which works with all local/web addresses/IPs
- [NEW] Ping skin with an additional skin to get a complete DNSlookup of the entered address/IP, does not work with local IPs!
  - Uses the API from hackertarget.com (~100 requests per day) instead of the API from ip-api.com
  - The old API often returned the AAAA-Record (= IPv6) and the ping couldn't work, now the first A-Record (if exists) gets parsed from the DNSlookup
- [NEW] Average latency calculation
- Added timeout setting

**Volume Control:**
- [FIX] Blocks didn't refresh after changing spectrum settings
- [FIX] Volume control with devices control threw an error in logs on startup
- [TWEAK] Blocks Analyzer uses now a single lua measure to colorize all blocks and checks if the block needs to be banged
- Changed some default settings for Spectrum/Blocks

## [4.0.0](https://github.com/Dudebaker/Gadgets-Additions/releases/tag/4.0.0) (2019-08-01)

**General:**
- [NEW] Style ModernGadgets: for anyone who needs some more gadgets styled in their common way
- [NEW] Color Picker: many colors can now be defined by the user globally through the launcher skin
- [NEW] Gallery Instagram
- [NEW] Gallery Unsplash
- [NEW] Keylocks
- Added buttons while hovering on all skins with multiple entries to add/remove entries without the use of the settings skin
- Added Rainmeter entry to all context menus

**BOINCstats:**
- [FIX] Adjusted to new design of boincstats.com

**Currencies & Cryptocurrencies:**
- Updated icons to v0.15 (now 437)

**Earthquakes:**
- Auto-resize image skins

**Launcher:**
- Updated ConfigActive plugin to v2.2.1

**Media Control:**
- [FIX] Play/Pause button didn't work with docked cover

**Ping:**
- [NEW] Redone skin to allow up to 5 ping monitors
- Added downtimes counter and max latency value
- Hover the address to see the pinged IP, if IPv6 gets returned, the ping doesn't work, currently there's no workaround for this

**System Info:**
- [FIX] Windows 7 showed zero in build-row

**Volume Control:**
- [NEW] Block Analyzer in multiple sizes: 3x3, 5x5, 7x7, 9x9, 11x11, 15x15, 25x25
- [REMOVED] Waveform visualizer since the histogram shows more or less "the same"
- Added settings for sensitivity and min/max frequencies
- Added drag-able volume-bar

**Usage Monitor:**
- [NEW] Additional skin without GPU/VRAM for Windows 7 users accessible with the context menu

## [3.4.0](https://github.com/Dudebaker/Gadgets-Additions/releases/tag/3.4.0) (2019-06-01)

**Earthquakes:**
- Show the date-title of the independent skin in the correct system format

**Media Control:**
- [NEW] Show a progress-bar over the docked cover image including a unique style for YouTube
- [NEW] Added Deezer, Plex and PocketCast icons

**RSS Reader:**
- Revamp of used regexes, more robust and flexible
- [NEW] Supports now 10 entries
- [NEW] Second skin "RSS Reader Alternative" mainly for reddit which uses a different regex for the datetime-format (yyyy-mm-ddTh:i:s instead of long datetime) and for the link (href instead of inside the tags)

**Usage Monitor:**
- Changed the default color on "N/A"-rows to grey in the independent skins
- [FIX] In the main skin the IO-Write row always showed zero

## [3.3.0](https://github.com/Dudebaker/Gadgets-Additions/releases/tag/3.3.0) (2019-05-13)

**Earthquakes, RSS Reader, Cryptocurrencies, GridcoinStats:**
- [NEW] The shown dates/times are now formatted to your local and GMT settings

**Gallery, Gallery Web:**
- [NEW] The skin will now be auto-resized in the height to show the image in the full skin width

**Media Control with now playing, Web Media Control:**
- [NEW] The cover-image can now be docked to the control skin
- [NEW] The independent cover skin will now be auto-resized in the height to show the cover-image in the full skin width

**Ping:**
- Fixed DNS to IP resolution

**Usage Monitor:**
- Performance improvements for colorizing the process names

## [3.2.0](https://github.com/Dudebaker/Gadgets-Additions/releases/tag/3.2.0) (2019-04-13)

**Currencies, Cryptocurrencies and Stocks:**
- All support now 10 entries and are predefined for a variety of currencies, cryptocurrencies, stocks and naturals

**Currencies:**
- Fixed the shown images and target currencies

**Media Control:**
- Fixed thumbs up/down for Spotify Desktop

**Usage Monitor:**
- New setting for colorizing the Top X entries constantly through all opened instances based on the process-name

## [3.1.0](https://github.com/Dudebaker/Gadgets-Additions/releases/tag/3.1.0) (2019-03-18)

**General:**
- [NEW] Additional style which uses windows accent color

**All skins:**
- Change file encoding from UTF-8 to UTF-16 LE with BOM

**Currencies:**
- Updated icons (now 412)

**Volume Control:**
- [REMOVED] History Analyzer with 10 bars
- [NEW] Histogram Analyzer with stereo support
- Performance improvements (device-change-check now "only" every 2 seconds)

## [3.0.0](https://github.com/Dudebaker/Gadgets-Additions/releases/tag/3.0.0) (2018-11-10)

**General:**
- [NEW] Style selection (Default, Blurred Edges, Solid, Glass Blur, Glass Acrylic) with the Launcher skin
- [NEW] System Info skin

**All skins:**
- [NEW] Opacity setting for each skin individually
- Rearranged some context menu entries

**Cryptocurrencies & Currencies:**
- Updated icons (now 393)

**Media Control:**
- Removed Spotify plugin, use the web media control and it will show now the correct title and icon

**Ping:**
- Fixed showing IPv6 instead of IPv4 resulting in not pinging

**Volume Control:**
- [NEW] Surround Analyzer
- [NEW] Waveform Analyzer
- Removed history/spectrum icons, open them over the context menu

**Usage Monitor:**
- Reduced default blacklist

## [2.4.0](https://github.com/Dudebaker/Gadgets-Additions/releases/tag/2.4.0) (2018-07-11)

**Currencies & Stocks:**
- Using now cnbc.com as source since bloomberg.com blocks Rainmeter

**Cryptocurrencies & Currencies:**
- Updated icons (now 337)

**Launcher:**
- Updated ConfigActive plugin to latest version

## [2.3.0](https://github.com/Dudebaker/Gadgets-Additions/releases/tag/2.3.0) (2018-06-02)

**General:**
- [NEW] Earthquakes
- [NEW] Launcher
- [NEW] Power Control
- [NEW] Search
- [NEW] Search Web
- [NEW] Media Control - Spotify
- [NEW] Media Control - WebNowPlaying

**All skins:**
- Custom context menu (can be disabled within launcher skin globally)
- Removed deprecated execute commands

**Cryptocurrencies:**
- Updated to CoinMarketCap API v2

**Currencies:**
- Updated icons (now 331)

**Media Control:**
- Extended with Spotify plugin and WebNowPlaying plugin
- Clickable progressbar (not working with Spotify plugin)
- Play/Pause/Stop button changes on mouseover to the action which will be executed

**Stocks:**
- Decode HTML-Tags in names

**Usage Monitor:**
- New icons
- Total value for each counter
- Grouping of process-instances can now be disabled in settings skin
- Whitelist function included so you can monitor even single processes
- Removed arrows for individual counter-view, the complete area is now clickable
- Fixed position of separators with scaling higher 1.00

**Volume Control:**
- Volume bar is now clickable

## [2.2.0](https://github.com/Dudebaker/Gadgets-Additions/releases/tag/2.2.0) (2018-05-06)

**General:**
- [NEW] Gallery
- [NEW] Gallery Web
- [NEW] Ping
- [NEW] RSS Reader
- [NEW] Shutdown Control

**All skins:**
- Fixed some default values with MiddleMouseClick

**GridcoinStats:**
- Added Nodes Status
- Fixed Regex Error in logs on none existing fork/chain replay

**Usage Monitor:**
- Adjusted Blacklist to new Rainmeter revision 3048 (pipe separator instead of comma)

## [2.1.0](https://github.com/Dudebaker/Gadgets-Additions/releases/tag/2.1.0) (2018-05-01)

**All skins:**
- All click-able or hover-able elements are now in all scaled sizes on their places!
- Fixed tooltips everywhere
- No more double click to open something, only via title text

**Usage Monitor:**
- Added icons for categories
- Removed table headers from views

**BOINCstats:**
- Adjusted the height a bit
- Removed table headers from best/last views

**GridcoinStats:**
- Adjusted the height a bit

**Media Control:**
- Tooltip of play button changes now to correct state

**Volume Control:**
- Speaker icon didn't change to mute in some conditions

**Cryptocurrencies:**
- Fixed graph calculation

**Notes:**
- Fixed snapping

**Shortcuts:**
- Fixed hover effects

## [2.0.0](https://github.com/Dudebaker/Gadgets-Additions/releases/tag/2.0.0) (2018-04-29)

*The release notes of 2.0.0 on GitHub are identical to those of 2.2.0.*

**General:**
- [NEW] Gallery
- [NEW] Gallery Web
- [NEW] Ping
- [NEW] RSS Reader
- [NEW] Shutdown Control

**All skins:**
- Fixed some default values with MiddleMouseClick

**GridcoinStats:**
- Added Nodes Status
- Fixed Regex Error in logs on none existing fork/chain replay

**Usage Monitor:**
- Adjusted Blacklist to new Rainmeter revision 3048 (pipe separator instead of comma)

## [1.5.0](https://github.com/Dudebaker/Gadgets-Additions/releases/tag/1.5.0) (2018-04-01)

**Notes:**
- [NEW] Show up to 5 notes with title, changeable directly in skin, not in editor

**Shortcuts:**
- [NEW] Show up to 6 file shortcuts
- Set Name, FileName, FilePath, FileArguments and FileIcon
- Button for automatic icon generation of entered filepath/filename

**Audio Visualizer:**
- Some performance improvements

**Crypto Currency Tracker:**
- Updated icons

**All skins:**
- Fixed some snapping functions of skin

## [1.4.0](https://github.com/Dudebaker/Gadgets-Additions/releases/tag/1.4.0) (2018-03-31)

**Currency Tracker:**
- Gets data for up to 5 currencies from bloomberg.com

**Stock Tracker:**
- Gets data for up to 5 stocks from bloomberg.com

**BOINCstats Tracker:**
- Added some mouseover effects
- Some bug fixes

**GridcoinStats Tracker:**
- Added some mouseover effects
- Some bug fixes

## [1.2.0](https://github.com/Dudebaker/Gadgets-Additions/releases/tag/1.2.0) (2018-03-18)

**BOINCstats Tracker:**
- Changed BOINC icon
- Show N/A while loading or if there's an error
- Added projects view
- Added projects settings (up to 10, use name out of project list)

**GridcoinStats Tracker:**
- Show N/A while loading or if there's an error
- Added projects view
- Added projects settings (up to 10, use name out of project specific site (top left))

## [1.1.0](https://github.com/Dudebaker/Gadgets-Additions/releases/tag/1.1.0) (2018-03-11)

**BOINCstats Tracker:**
- [NEW] A tracker which shows some data from the BOINCstats page with a given CPID from the settings page
- Two views, one includes the percentage of the shares

**Crypto Tracker:**
- Complete revamp of this skin
- Supports now two sources: CoinMarketCap.com and Cryptonator.com
- Added icons for sources
- Added icons for currencies (260 included)
- 2 views per source, one with a history graph which fills itself over time (since no API has currently this data)

**GridcoinStats Tracker:**
- Added the Gridcoin icon
- Added some separators

**Top Processes:**
- Added perfmon icon
- Added some separators
- Added automated height

## [1.0.0](https://github.com/Dudebaker/Gadgets-Additions/releases/tag/1.0.0) (2017-08-18)

A Rainmeter skin suite which contains currently the following skins:
- Audio Visualizer v2.4
- Crypto Tracker v1.1
- GridcoinStats Tracker v1.1
- Top Processes v2.1
