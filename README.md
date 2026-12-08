# ShyFox Remastered

<div>
 <a href='https://www.mozilla.org'><img src="https://img.shields.io/badge/Firefox-161-orange?logo=firefox"></a>
 <a href='https://github.com/Naezr/ShyFox'><img src="https://img.shields.io/badge/based%20on-Naezr%2FShyFox-purple"></a>
 <a href='LICENSE'><img src="https://img.shields.io/badge/license-MPL--2.0-blue"></a>
</div>

<br>

A remaster of [**ShyFox**](https://github.com/Naezr/ShyFox) by [Naezr](https://github.com/Naezr), rebuilt for Firefox 161 and later.

The original ShyFox has not been maintained since January 2025. Newer Firefox versions broke most of it: a removed media query, renamed color variables, a urlbar that became a popover, and windows that no longer carry the attributes the theme relied on. ShyFox Remastered keeps the original idea and look: the website takes the whole window, and the panels hide at the edges until you need them.

It no longer needs Sidebery or the Userchrome Toggle extension. Tabs are Firefox's own native vertical tabs, and the panels hide on their own.

<div align="center">
 <img width="49%" src="docs/clean.png"> <img width="49%" src="docs/tabs.png">
 <img width="98%" src="docs/settings.png">
</div>

## What changed from ShyFox

| ShyFox 3.8 | ShyFox Remastered |
| --- | --- |
| Tabs in Sidebery | Native Firefox vertical tabs, styled the same way: pinned tabs as tiles and the accent color on the active tab |
| Panels toggled with the Userchrome Toggle extension | Panels hide by themselves and come back when the mouse touches the window edge |
| Options in `about:config` (`shyfox.*` prefs) | Options in a small toolbar extension, **ShyFox Settings**, applied instantly |
| Broken on Firefox 133+ | Works on Firefox 161 |
| - | Accent color presets, a clean mode with a shortcut, and pinned panels |
| - | Icons for the tab context menu and for the menu entries Firefox added since |
| - | Drag the window by the margin around the page |
| - | Window buttons shaped like the other toolbar buttons |
| - | Size, margin, animation and reveal delay presets |
| - | Tab groups as tinted header rows, a new tab page rebuilt for Firefox 161 |
| - | Install scripts for Windows, Linux and macOS |

## Install

Download this repository (**Code**, **Download ZIP**) and unzip it. Close Firefox, then run the installer from the unzipped folder.

**Windows**, in PowerShell:

```powershell
powershell -ExecutionPolicy Bypass -File install.ps1
```

**Linux and macOS**, in a terminal:

```sh
sh install.sh
```

The installer finds the profile Firefox opens, moves any existing `chrome` folder and `user.js` to a dated backup next to them, and copies the theme. Options:

| Windows | Linux and macOS | What it does |
| --- | --- | --- |
| `-Accent red` | `--accent red` | Accent color for the toolbars and internal pages: blue, red, purple, green, orange or pink |
| `-ProfilePath <folder>` | `--profile <folder>` | Install into another profile (see `about:support`, **Profile Folder**) |
| `-NoUserJs` | `--no-user-js` | Keep your own `user.js` |

Start Firefox. If the tabs show as a slim strip of icons, click the sidebar button (top left) to switch to the floating panel.

To install by hand instead: open `about:support`, click **Open Folder** next to **Profile Folder**, and copy the `chrome` folder and `user.js` into that folder.

`user.js` turns on what the theme needs: custom stylesheets, the new sidebar with vertical tabs, and SVG icon colors. It also enables a few small address bar features. Read it before you copy it.

### ShyFox Settings (optional extension)

The `extension` folder has a toolbar button for the theme settings. Without it, the theme runs on its defaults.

Release builds of Firefox only install signed extensions permanently. You have two options:

* **Try it now:** open `about:debugging#/runtime/this-firefox`, click **Load Temporary Add-on** and pick `extension/manifest.json`. It stays until you restart Firefox.
* **Keep it:** zip the contents of `extension` (not the folder itself), upload the zip to [addons.mozilla.org](https://addons.mozilla.org/developers/addon/submit/distribution) as **On your own**, and install the signed `.xpi` Mozilla sends back. Signing is automatic and the extension is not published on the store.

To use the settings in private windows, allow the extension to **Run in Private Windows** in `about:addons`.

## Using it

* Panels come out when the mouse rests on a window edge for a short moment, so brushing past an edge does nothing.
* **Top edge:** the toolbox, with the address bar, buttons and window controls. `Ctrl+L` brings it out too.
* **Left edge:** the vertical tabs, with the sidebar launcher at the bottom.
* **Margin around the page:** drag it to move the window.
* Panels stay out while you hover them, type in them, or have one of their menus open.
* The thin bar on the top edge shows page loading and download progress.

### Keeping panels on screen

| How | What stays |
| --- | --- |
| Sidebar button (top left) | Toggles between the floating tabs panel and a slim strip of tab icons that stays on screen |
| Menu bar on (right-click the toolbar, **Menu Bar**) | The top bar, pinned above the page with the menu bar |
| `Alt+Shift+T` or right-click a tab, **Always show tabs** | The full tabs panel (extension) |
| `Alt+Shift+B` | The top bar (extension) |

A pinned panel takes its own space and pushes the page aside instead of covering it.

### Tabs

* Pinned tabs show as tiles above a thin line, regular tabs and tab groups below it.
* Tab groups show as a header row tinted with the group color. Click it to fold the group, which then shows as a solid pill.
* The active tab has an accent outline. Hovering a tab shows its close button.
* Tabs that are not loaded yet, for example after a restart, are dimmed.
* Drag tabs to reorder them. The panel stays open while you drag.

### Settings

| Setting | What it does |
| --- | --- |
| Accent color | Blue, red, purple, green, orange or pink |
| Clean mode (`Alt+Shift+C`) | The page and nothing else. No margins, no edge bars, no hover. Keyboard shortcuts still bring the panels out |
| Always show tabs / top bar (`Alt+Shift+T` / `Alt+Shift+B`) | Pins a panel in place and pushes the page aside |
| Tabs panel | Narrow, normal or wide |
| Margins | Thin, normal or wide gap around the page |
| Animations | Fast, normal or slow panels |
| Reveal delay | How long the mouse has to rest on an edge: none, short or long |
| Accent from icon color | Uses your Firefox theme's icon color as the accent |
| Floating search | The address bar drops to the middle of the window while you type |
| Compact extensions menu | Extensions panel as a grid of icons |
| Larger context menus | More padding in right-click menus |
| Context menu icons | Icons next to every entry in right-click menus |
| Monochrome extension icons (toolbar, menus) | Two settings that recolor known extension icons to match the theme |

### New tab page

The new tab page shows the ShyFox wallpaper behind see-through tiles and cards. If you pick a wallpaper in the new tab page settings, Firefox's own wallpaper is used instead. Replace `chrome/wallpaper.png` (and optionally `chrome/wallpaper-light.png` for light themes) to use your own picture.

### Customizing

Sizes, roundings, colors and animation timings live at the top of `chrome/ShyFox/shy-variables.css`. For example:

```css
--shy-accent-color: #3584E4;  /* default accent */
--margin: 0.8rem;             /* gap around the page */
--sdbr-wdt: 300px;            /* tabs panel width */
--hide-delay: 0.3s;           /* how long a panel waits before hiding */
--show-delay: 0.15s;          /* how long the mouse rests on an edge before a panel shows */
```

## How the settings reach the CSS

A WebExtension cannot change `about:config` or edit `userChrome.css`. The extension writes invisible Unicode characters at the start of the window title with `windows.update({titlePreface})`, and the stylesheets read them with `:root[titlepreface*="\XXXX"]`. Each setting has its own character, listed in `extension/settings.js`. It is a hack, but no other channel exists. The extension also uses this to keep the tabs panel open while a tab context menu is open, because CSS cannot see an open menu.

## Known limitations

* Internal pages such as `about:preferences` and the new tab page cannot see the window title, so they use the accent written in `shy-variables.css`. Pick the same color with the installer's accent option, or edit `--shy-accent-color` in that file.
* The monochrome icon option for Simple Translate on web pages still uses the `shyfox.enable.ext.mono.context.icons` pref in `about:config`, for the same reason.
* Tested on Windows. Linux should work. macOS is untested.
* Firefox changes its interface often. Report what breaks.

## Credits

* [**Naezr**](https://github.com/Naezr): ShyFox, its design, icons, wallpapers and most of the CSS this remaster is built on.
* Everyone credited by the original ShyFox: [MrOtherGuy](https://github.com/MrOtherGuy), the [MightyFox concept](https://www.reddit.com/r/FirefoxCSS/comments/195n51c/mightyfox_an_idea_need_help_to_build_it_up/), [arcticfox-theme](https://github.com/sirlan-ff00ff/arcticfox-theme), [Lepton](https://github.com/black7375/Firefox-UI-Fix) (icons), and [minearchive](https://t.me/kartoshka_vpered) (wallpaper).

## License

[Mozilla Public License 2.0](LICENSE), same as the original ShyFox.
