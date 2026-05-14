From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unity-test: fix clang build
Date: Thu, 14 May 2026 10:20:12 +0000
Message-ID: <520032.c4449786315@nixpkgs.nixlore.dev>
In-Reply-To: <520032@nixpkgs.nixlore.dev>
References: <520032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520032#issuecomment-4449786315
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#520032](https://github.com/NixOS/nixpkgs/pull/520032)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520032`
Commit: [`06561906e08798f8635257b34be84a06ee09a4c2`](https://github.com/NixOS/nixpkgs/commit/06561906e08798f8635257b34be84a06ee09a4c2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/06561906e08798f8635257b34be84a06ee09a4c2..pull/520032/head))
Merge: [`9964d91d7a0bc2b8af140e1ea159769b97f41418`](https://github.com/NixOS/nixpkgs/commit/9964d91d7a0bc2b8af140e1ea159769b97f41418)

Logs: https://github.com/matteo-pacini/nixpkgs-review-gha/actions/runs/25848057047

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- chatty
- libgdata
- libgdata.dev
- libgdata.installedTests

  :x: 3 packages failed to build:

- calls
- calls.devdoc
- isle-portable

  :white_check_mark: 188 packages built:

- CuboCore.coreaction
- CuboCore.corearchiver
- CuboCore.corefm
- CuboCore.coregarage
- CuboCore.corehunt
- CuboCore.coreimage
- CuboCore.coreinfo
- CuboCore.corekeyboard
- CuboCore.corepad
- CuboCore.corepaint
- CuboCore.corepdf
- CuboCore.corepins
- CuboCore.corerenamer
- CuboCore.coreshot
- CuboCore.corestats
- CuboCore.coreterminal
- CuboCore.coretime
- CuboCore.coretoppings
- CuboCore.coreuniverse
- CuboCore.libcsys
- adapta-gtk-theme
- almanah
- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- astal.cava
- astal.mpris
- ayatana-indicator-datetime
- blivet-gui
- blivet-gui.dist
- bubblemail
- bubblemail.dist
- budgie-control-center
- budgie-control-center.debug
- cantata
- cava
- cavalcade
- cavalcade.dist
- cavalier
- cavasik
- cheese
- cheese.devdoc
- cheese.man
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- clementine
- endeavour
- enlightenment.enlightenment
- eos-installer
- evolution
- evolution-data-server
- evolution-data-server-gtk4
- evolution-data-server-gtk4.dev
- evolution-data-server.dev
- evolution-ews
- evolution.man
- evolutionWithPlugins
- exaile
- folks
- folks.dev
- folks.devdoc
- geary
- gitg
- gnome-applets
- gnome-browser-connector
- gnome-calendar
- gnome-contacts
- gnome-control-center
- gnome-control-center.debug
- gnome-disk-utility
- gnome-flashback
- gnome-multi-writer
- gnome-music
- gnome-notes
- gnome-online-accounts
- gnome-online-accounts-gtk
- gnome-online-accounts.debug
- gnome-online-accounts.dev
- gnome-online-accounts.devdoc
- gnome-online-accounts.man
- gnome-panel
- gnome-panel-with-modules
- gnome-panel.dev
- gnome-panel.man
- gnome-photos
- gnome-photos.installedTests
- gnome-session
- gnome-session.debug
- gnome-session.sessions
- gnome-shell
- gnome-shell.debug
- gnome-shell.devdoc
- gnome-tweaks
- gnome.gvfs
- gnome.gvfs.debug
- gnome.nixos-gsettings-overrides
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.gsconnect.installedTests
- grilo-plugins
- gvfs
- gvfs.debug
- hardinfo2
- hyprlauncher
- hyprpanel
- hyprpaper
- hyprpwcenter
- hyprshutdown
- hyprtoolkit
- iniparser
- kurve
- libblockdev
- libblockdev.dev
- libblockdev.devdoc
- libblockdev.python
- libcava
- libmsgraph
- libmsgraph.dev
- libmsgraph.devdoc
- libndctl
- libndctl.dev
- libndctl.man
- lomiri.lomiri-music-app
- lomiri.mediascanner2
- lomiri.mediascanner2.dev
- marble-shell-theme
- mate-control-center
- mate-panel-with-applets
- mate-settings-daemon-wrapped
- mate-settings-daemon-wrapped.man
- mate-utils
- mate-utils.man
- matrix-gtk-theme
- mediawriter
- mojave-gtk-theme
- mpd-notification
- nemo
- nemo-fileroller
- nemo-preview
- nemo-python
- nemo-seahorse
- nemo-with-extensions
- nemo.dev
- nemo.man
- netatalk
- ns-usbloader
- pantheon.elementary-calendar
- pantheon.elementary-greeter
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-mail
- pantheon.elementary-monitor
- pantheon.elementary-session-settings
- pantheon.elementary-tasks
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-onlineaccounts
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-with-indicators
- phosh
- phosh-mobile-settings
- planify
- plasticity
- python313Packages.blivet
- python313Packages.blivet.dist
- python314Packages.blivet
- python314Packages.blivet.dist
- rapid-photo-downloader
- rapid-photo-downloader.dist
- rapidraw
- swaynotificationcenter
- swaysettings
- themechanger
- tokyonight-gtk-theme
- totem
- udiskie
- udiskie.dist
- udisks
- udisks.dev
- udisks.devdoc
- udisks.man
- unity-test
- unity-test.dev
- usbimager
- usermount
- valent
- vifm-full
- vimix-gtk-themes
- waybar

---

Error logs: `x86_64-linux`

calls
<pre>[468/483] Linking target plugins/provider/tests/srtp
[469/483] Linking target plugins/provider/tests/sip
[470/483] Linking target plugins/provider/tests/sdp-crypto
[471/483] Linking target tests/emergency-call-types
[472/483] Linking target tests/services/calls-dbus-server
[473/483] Linking target tests/manager
[474/483] Linking target tests/util
[475/483] Linking target tests/plugins
[476/483] Linking target tests/ui-call
[477/483] Linking target tests/ringer
[478/483] Linking target tests/settings
[479/483] Linking target tests/contacts
[480/483] Linking target tests/dbus
[481/483] Generating doc/man-gnome-calls with a custom command (wrapped by meson to capture output)
[482/483] Linking target doc/libcalls-doc.so
[483/483] Linking target tests/application
buildPhase completed in 4 minutes 28 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
bwrap: setting up uid map: Permission denied</pre>

---
### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- chatty
- libgdata
- libgdata.dev
- libgdata.installedTests

  :x: 3 packages failed to build:

- calls
- calls.devdoc
- isle-portable

  :white_check_mark: 180 packages built:

- CuboCore.coreaction
- CuboCore.corearchiver
- CuboCore.corefm
- CuboCore.coregarage
- CuboCore.corehunt
- CuboCore.coreimage
- CuboCore.coreinfo
- CuboCore.corekeyboard
- CuboCore.corepad
- CuboCore.corepaint
- CuboCore.corepdf
- CuboCore.corepins
- CuboCore.corerenamer
- CuboCore.coreshot
- CuboCore.corestats
- CuboCore.coreterminal
- CuboCore.coretime
- CuboCore.coretoppings
- CuboCore.coreuniverse
- CuboCore.libcsys
- adapta-gtk-theme
- almanah
- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- astal.cava
- astal.mpris
- ayatana-indicator-datetime
- bubblemail
- bubblemail.dist
- budgie-control-center
- budgie-control-center.debug
- cantata
- cava
- cavalcade
- cavalcade.dist
- cavalier
- cavasik
- cheese
- cheese.devdoc
- cheese.man
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- clementine
- endeavour
- enlightenment.enlightenment
- eos-installer
- evolution
- evolution-data-server
- evolution-data-server-gtk4
- evolution-data-server-gtk4.dev
- evolution-data-server.dev
- evolution-ews
- evolution.man
- evolutionWithPlugins
- exaile
- folks
- folks.dev
- folks.devdoc
- geary
- gitg
- gnome-applets
- gnome-browser-connector
- gnome-calendar
- gnome-contacts
- gnome-control-center
- gnome-control-center.debug
- gnome-disk-utility
- gnome-flashback
- gnome-multi-writer
- gnome-music
- gnome-notes
- gnome-online-accounts
- gnome-online-accounts-gtk
- gnome-online-accounts.debug
- gnome-online-accounts.dev
- gnome-online-accounts.devdoc
- gnome-online-accounts.man
- gnome-panel
- gnome-panel-with-modules
- gnome-panel.dev
- gnome-panel.man
- gnome-photos
- gnome-photos.installedTests
- gnome-session
- gnome-session.debug
- gnome-session.sessions
- gnome-shell
- gnome-shell.debug
- gnome-shell.devdoc
- gnome-tweaks
- gnome.gvfs
- gnome.gvfs.debug
- gnome.nixos-gsettings-overrides
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.gsconnect.installedTests
- grilo-plugins
- gvfs
- gvfs.debug
- hardinfo2
- hyprlauncher
- hyprpanel
- hyprpaper
- hyprpwcenter
- hyprshutdown
- hyprtoolkit
- iniparser
- kurve
- libblockdev
- libblockdev.dev
- libblockdev.devdoc
- libblockdev.python
- libcava
- libmsgraph
- libmsgraph.dev
- libmsgraph.devdoc
- libndctl
- libndctl.dev
- libndctl.man
- lomiri.lomiri-music-app
- lomiri.mediascanner2
- lomiri.mediascanner2.dev
- marble-shell-theme
- mate-control-center
- mate-panel-with-applets
- mate-settings-daemon-wrapped
- mate-settings-daemon-wrapped.man
- mate-utils
- mate-utils.man
- matrix-gtk-theme
- mediawriter
- mojave-gtk-theme
- mpd-notification
- nemo
- nemo-fileroller
- nemo-preview
- nemo-python
- nemo-seahorse
- nemo-with-extensions
- nemo.dev
- nemo.man
- netatalk
- ns-usbloader
- pantheon.elementary-calendar
- pantheon.elementary-greeter
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-mail
- pantheon.elementary-monitor
- pantheon.elementary-session-settings
- pantheon.elementary-tasks
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-onlineaccounts
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-with-indicators
- phosh
- phosh-mobile-settings
- planify
- rapid-photo-downloader
- rapid-photo-downloader.dist
- rapidraw
- swaynotificationcenter
- swaysettings
- themechanger
- tokyonight-gtk-theme
- totem
- udiskie
- udiskie.dist
- udisks
- udisks.dev
- udisks.devdoc
- udisks.man
- unity-test
- unity-test.dev
- usermount
- valent
- vifm-full
- vimix-gtk-themes
- waybar

---

Error logs: `aarch64-linux`

calls
<pre>[468/483] Linking target plugins/provider/tests/sip
[469/483] Linking target plugins/provider/tests/srtp
[470/483] Linking target plugins/provider/tests/sdp-crypto
[471/483] Linking target tests/emergency-call-types
[472/483] Linking target tests/services/calls-dbus-server
[473/483] Linking target tests/util
[474/483] Linking target tests/manager
[475/483] Linking target tests/plugins
[476/483] Linking target tests/ui-call
[477/483] Linking target tests/settings
[478/483] Linking target tests/ringer
[479/483] Linking target tests/dbus
[480/483] Linking target tests/contacts
[481/483] Generating doc/man-gnome-calls with a custom command (wrapped by meson to capture output)
[482/483] Linking target doc/libcalls-doc.so
[483/483] Linking target tests/application
buildPhase completed in 3 minutes 10 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
bwrap: setting up uid map: Permission denied</pre>

---
### `x86_64-darwin` (sandbox = false)

  :x: 2 packages failed to build:

- cavasik
- isle-portable

  :white_check_mark: 7 packages built:

- cava
- cavalcade
- cavalcade.dist
- iniparser
- libcava
- unity-test
- unity-test.dev

---
### `aarch64-darwin` (sandbox = false)

  :x: 2 packages failed to build:

- cavasik
- isle-portable

  :white_check_mark: 7 packages built:

- cava
- cavalcade
- cavalcade.dist
- iniparser
- libcava
- unity-test
- unity-test.dev
