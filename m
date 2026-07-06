From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openresolv: 3.17.0 -> 3.17.4
Date: Mon, 06 Jul 2026 01:33:52 +0000
Message-ID: <469731.c4888392519@nixpkgs.nixlore.dev>
In-Reply-To: <469731@nixpkgs.nixlore.dev>
References: <469731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469731#issuecomment-4888392519
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 469731`
Commit: `55e100bea88c9140dc04292118c3d9c7e730f6e5`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- kdePackages.itinerary

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 4 packages failed to build:

- hyprlandPlugins.hypr-darkwindow
- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.imgborders

  :white_check_mark: 2 tests built:

- nixosTests.simple-container
- nixosTests.simple-vm

  :white_check_mark: 462 packages built:

- CuboCore.coretoppings
- adapta-gtk-theme
- ags_1
- airgeddon
- amnezia-vpn
- amneziawg-tools
- antigravity
- antigravity-fhs
- appgate-sdp
- arma3-unix-launcher
- astal.network
- autosuspend
- ayatana-indicator-bluetooth
- ayatana-indicator-datetime
- ayatana-indicator-display
- ayatana-indicator-messages
- ayatana-indicator-power
- ayatana-indicator-session
- ayatana-indicator-sound
- better-control
- blueman
- bottles
- bottles-unwrapped
- bs-manager
- budgie-analogue-clock-applet
- budgie-control-center
- budgie-desktop
- budgie-desktop-with-plugins
- budgie-gsettings-overrides
- budgie-session
- budgie-systemmonitor-applet
- budgie-user-indicator-redux
- buteo-syncfw
- cage
- cagebreak
- cambalache
- casilda
- cheese
- cinnamon
- cinnamon-control-center
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- cinnamon-session
- cinnamon-settings-daemon
- claws-mail
- clight
- cobang
- code-cursor
- code-cursor-fhs
- code-nautilus
- collision
- connman
- connman-gtk
- connmanFull
- connman_dmenu
- dbmonster
- dbus-test-runner
- deskflow
- devin-desktop
- dropbox-cli
- dwl
- easyroam-connect-desktop
- eduvpn-client
- eiciel
- eloquent
- faugus-launcher
- field-monitor
- file-roller
- firewalld
- firewalld-gui
- fprintd-tod
- fractal
- game-rs
- gamescope
- gnome-applets
- gnome-bluetooth
- gnome-browser-connector
- gnome-control-center
- gnome-disk-utility
- gnome-flashback
- gnome-initial-setup
- gnome-music
- gnome-network-displays
- gnome-panel-with-modules
- gnome-photos
- gnome-power-manager
- gnome-remote-desktop
- gnome-session
- gnome-settings-daemon
- gnome-settings-daemon48 (pantheon.gnome-settings-daemon)
- gnome-shell
- gnome-terminal
- gnome-tweaks
- gnome-usage
- gnome.nixos-gsettings-overrides
- gnomeExtensions.desktop-icons-ng-ding
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.gtk4-desktop-icons-ng-ding
- gp-saml-gui
- gpclient
- grilo-plugins
- grimblast
- haskellPackages.gi-nm
- hdrop
- heroic
- heroic-unwrapped
- hyprland
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprfocus
- hyprlandPlugins.hyprspace
- hyprmoncfg
- hyprpanel
- hyprshade
- hyprshell
- hyprshot
- ifwifi
- input-leap
- insync-nautilus
- itch
- ivpn-service
- ivpn-ui
- jami
- kara
- kde-rounded-corners
- kdePackages.accounts-qml-module (qt6Packages.accounts-qml-module)
- kdePackages.accounts-qt (qt6Packages.accounts-qt)
- kdePackages.akonadi
- kdePackages.akonadi-calendar
- kdePackages.akonadi-calendar-tools
- kdePackages.akonadi-contacts
- kdePackages.akonadi-import-wizard
- kdePackages.akonadi-mime
- kdePackages.akonadi-search
- kdePackages.akonadiconsole
- kdePackages.akregator
- kdePackages.calendarsupport
- kdePackages.dynamic-workspaces
- kdePackages.eventviews
- kdePackages.grantlee-editor
- kdePackages.incidenceeditor
- kdePackages.kaccounts-integration
- kdePackages.kaccounts-providers
- kdePackages.kaddressbook
- kdePackages.kalarm
- kdePackages.karousel
- kdePackages.kdeconnect-kde
- kdePackages.kdepim-addons
- kdePackages.kdepim-runtime
- kdePackages.kdeplasma-addons
- kdePackages.kgpg
- kdePackages.kinfocenter
- kdePackages.kio-gdrive
- kdePackages.kleopatra
- kdePackages.kmail
- kdePackages.kmail-account-wizard
- kdePackages.koi
- kdePackages.kongress
- kdePackages.kontact
- kdePackages.korganizer
- kdePackages.kosmindoormap
- kdePackages.kpublictransport
- kdePackages.krohnkite
- kdePackages.kscreen
- kdePackages.ksystemstats
- kdePackages.ktrip
- kdePackages.kup
- kdePackages.kwin
- kdePackages.kwin-x11
- kdePackages.kzones
- kdePackages.libgravatar
- kdePackages.libksieve
- kdePackages.libqtdbusmock (qt6Packages.libqtdbusmock)
- kdePackages.libqtdbustest (qt6Packages.libqtdbustest)
- kdePackages.mailcommon
- kdePackages.mailimporter
- kdePackages.mbox-importer
- kdePackages.merkuro
- kdePackages.messagelib
- kdePackages.networkmanager-qt
- kdePackages.pim-data-exporter
- kdePackages.pim-sieve-editor
- kdePackages.pimcommon
- kdePackages.plasma-bigscreen
- kdePackages.plasma-browser-integration
- kdePackages.plasma-desktop
- kdePackages.plasma-login-manager
- kdePackages.plasma-mobile
- kdePackages.plasma-nm
- kdePackages.plasma-pa
- kdePackages.plasma-pass
- kdePackages.plasma-sdk
- kdePackages.plasma-setup
- kdePackages.plasma-vault
- kdePackages.plasma-workspace
- kdePackages.plasma5support
- kdePackages.powerdevil
- kdePackages.qmenumodel (qt6Packages.qmenumodel)
- kdePackages.qrca
- kdePackages.sierra-breeze-enhanced (qt6Packages.sierra-breeze-enhanced)
- kdePackages.wacomtablet
- kdePackages.xdg-desktop-portal-kde
- kdePackages.zanshin
- kiro
- kiro-fhs
- kmymoney
- kodiPackages.steam-launcher
- kwin-script-geometry-change
- labwc
- libayatana-common
- libei
- libnma
- libnma-gtk4
- libsForQt5.accounts-qml-module
- libsForQt5.accounts-qt
- libsForQt5.libqtdbusmock
- libsForQt5.libqtdbustest
- libsForQt5.qmenumodel
- linux-router
- linux-router-without-wifi
- linux-wifi-hotspot
- localsearch
- solaar (logitech-udev-rules)
- lomiri-qt6.gmenuharness
- lomiri-qt6.lomiri-action-api
- lomiri-qt6.lomiri-api
- lomiri-qt6.lomiri-app-launch
- lomiri-qt6.lomiri-content-hub
- lomiri-qt6.lomiri-download-manager
- lomiri-qt6.lomiri-indicator-network
- lomiri-qt6.lomiri-thumbnailer
- lomiri-qt6.lomiri-ui-extras
- lomiri-qt6.lomiri-ui-toolkit
- lomiri-qt6.lomiri-url-dispatcher
- lomiri-qt6.morph-browser
- lomiri.gmenuharness
- lomiri.libusermetrics
- lomiri.lomiri
- lomiri.lomiri-action-api
- lomiri.lomiri-api
- lomiri.lomiri-app-launch
- lomiri.lomiri-calculator-app
- lomiri.lomiri-calendar-app
- lomiri.lomiri-camera-app
- lomiri.lomiri-clock-app
- lomiri.lomiri-content-hub
- lomiri.lomiri-docviewer-app
- lomiri.lomiri-download-manager
- lomiri.lomiri-filemanager-app
- lomiri.lomiri-gallery-app
- lomiri.lomiri-history-service
- lomiri.lomiri-indicator-datetime
- lomiri.lomiri-indicator-network
- lomiri.lomiri-mediaplayer-app
- lomiri.lomiri-music-app
- lomiri.lomiri-notifications
- lomiri.lomiri-polkit-agent
- lomiri.lomiri-push-qml
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-telephony-service
- lomiri.lomiri-terminal-app
- lomiri.lomiri-thumbnailer
- lomiri.lomiri-ui-extras
- lomiri.lomiri-ui-toolkit
- lomiri.lomiri-url-dispatcher
- lomiri.qtmir
- lomiri.teleports
- lomiri.u1db-qt
- lutris
- mango
- marble-shell-theme
- mate-applets
- mate-panel-with-applets
- mate-power-manager
- mate-tweak
- matrix-gtk-theme
- me3
- minigalaxy
- mir
- mir_2_15
- miracle-wm
- miriway
- mixxx
- mojave-gtk-theme
- mozillavpn
- muffin
- mutter
- mutter48 (pantheon.mutter)
- nautilus
- nautilus-open-any-terminal
- nautilus-open-in-blackbox
- nautilus-python
- nemo-fileroller
- nemo-with-extensions
- nero-umu
- networkmanager
- networkmanager-fortisslvpn
- networkmanager-iodine
- networkmanager-l2tp
- networkmanager-openconnect
- networkmanager-openvpn
- networkmanager-ssh
- networkmanager-sstp
- networkmanager-strongswan
- networkmanager-vpnc
- networkmanager_dmenu
- networkmanagerapplet
- nmgui
- nordic
- nordvpn
- nwg-panel
- openconnect
- openconnect_openssl
- opengamepadui
- openresolv
- pantheon-tweaks
- pantheon.elementary-greeter
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-monitor
- pantheon.elementary-onboarding
- pantheon.elementary-session-settings
- pantheon.elementary-settings-daemon
- pantheon.elementary-shortcut-overlay
- pantheon.file-roller-contract
- pantheon.gala
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-bluetooth
- pantheon.switchboard-plug-keyboard
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-plug-network
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.switchboard-plug-security-privacy
- pantheon.switchboard-with-plugs
- pantheon.wingpanel
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-a11y
- pantheon.wingpanel-indicator-bluetooth
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-indicator-keyboard
- pantheon.wingpanel-indicator-network
- pantheon.wingpanel-indicator-nightlight
- pantheon.wingpanel-indicator-notifications
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-indicator-sound
- pantheon.wingpanel-quick-settings
- pantheon.wingpanel-with-indicators
- papers
- phoc
- phosh
- phosh-mobile-settings
- plasma-panel-colorizer
- plasma-panel-spacer-extended
- playonlinux
- power-profiles-daemon
- pritunl-client
- proton-vpn
- proton-vpn-cli
- protontricks
- python313Packages.nmcli
- python313Packages.proton-vpn-api-core
- python313Packages.proton-vpn-daemon
- python313Packages.python-dbusmock
- python313Packages.qtile
- python313Packages.qtile-bonsai
- python313Packages.qtile-extras
- python314Packages.nmcli
- python314Packages.proton-vpn-api-core
- python314Packages.proton-vpn-daemon
- python314Packages.python-dbusmock
- python314Packages.qtile
- python314Packages.qtile-bonsai
- python314Packages.qtile-extras
- rimsort
- river
- river-classic
- rivercarro
- rmenu
- rofi-network-manager
- rofi-vpn
- rosenpass-tools
- scenefx
- selinux-sandbox (selinuxPackages.selinux-sandbox)
- steam
- steam-run
- steam-run-free
- steam-tui
- steamcmd
- streamcontroller
- strongswan
- strongswanNM
- strongswanTNC
- strongswanTPM
- sway
- sway-contrib.grimshot
- sway-unwrapped
- swayfx
- swayfx-unwrapped
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
- themechanger
- thermald
- tinywl
- tokyonight-gtk-theme
- totem
- ubports-click
- umu-launcher
- update-resolv-conf
- upower
- utterly-nord-plasma
- vimix-gtk-themes
- vpnc
- vpnc-scripts
- vscode
- vscode-fhs
- vscode-with-extensions
- vscodium
- vscodium-fhs
- wayback-x11
- waybar
- waybox
- wayfire
- wayfirePlugins.wayfire-plugins-extra
- wayfirePlugins.wcm
- wayfirePlugins.wf-shell
- waytrogen
- waywall
- wemeet
- weston
- wgnord
- wifi-qr
- wingpanel-indicator-namarupa
- wio
- wireguard-tools
- wlprop
- wlroots_0_19
- wlroots_0_20
- x11docker
- xdg-desktop-portal
- xdg-desktop-portal-gnome
- xdg-desktop-portal-gtk
- xdg-desktop-portal-hyprland
- xdg-desktop-portal-luminous
- xdg-desktop-portal-phosh
- xdg-desktop-portal-shana
- xdg-desktop-portal-termfilechooser
- xdg-desktop-portal-xapp
- xfce4-power-manager
- xfce4-systemload-plugin
- xfce4-weather-plugin
- xivlauncher
- xwayland
- xwayland-run
- xwayland-satellite

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- kdePackages.itinerary

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 7 packages failed to build:

- hyprlandPlugins.hypr-darkwindow
- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.imgborders
- river
- river-classic
- rivercarro

  :white_check_mark: 2 tests built:

- nixosTests.simple-container
- nixosTests.simple-vm

  :white_check_mark: 428 packages built:

- CuboCore.coretoppings
- adapta-gtk-theme
- ags_1
- airgeddon
- amnezia-vpn
- amneziawg-tools
- antigravity
- antigravity-fhs
- appgate-sdp
- astal.network
- autosuspend
- ayatana-indicator-bluetooth
- ayatana-indicator-datetime
- ayatana-indicator-display
- ayatana-indicator-messages
- ayatana-indicator-power
- ayatana-indicator-session
- ayatana-indicator-sound
- better-control
- blueman
- bottles
- bottles-unwrapped
- budgie-analogue-clock-applet
- budgie-control-center
- budgie-desktop
- budgie-desktop-with-plugins
- budgie-gsettings-overrides
- budgie-session
- budgie-systemmonitor-applet
- budgie-user-indicator-redux
- buteo-syncfw
- cage
- cagebreak
- cambalache
- casilda
- cheese
- cinnamon
- cinnamon-control-center
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- cinnamon-session
- cinnamon-settings-daemon
- claws-mail
- clight
- cobang
- code-cursor
- code-cursor-fhs
- code-nautilus
- collision
- connman
- connman-gtk
- connmanFull
- connman_dmenu
- dbmonster
- dbus-test-runner
- deskflow
- dwl
- eduvpn-client
- eiciel
- eloquent
- field-monitor
- file-roller
- firewalld
- firewalld-gui
- fprintd-tod
- fractal
- gamescope
- gnome-applets
- gnome-bluetooth
- gnome-browser-connector
- gnome-control-center
- gnome-disk-utility
- gnome-flashback
- gnome-initial-setup
- gnome-music
- gnome-network-displays
- gnome-panel-with-modules
- gnome-photos
- gnome-power-manager
- gnome-remote-desktop
- gnome-session
- gnome-settings-daemon
- gnome-settings-daemon48 (pantheon.gnome-settings-daemon)
- gnome-shell
- gnome-terminal
- gnome-tweaks
- gnome-usage
- gnome.nixos-gsettings-overrides
- gnomeExtensions.desktop-icons-ng-ding
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.gtk4-desktop-icons-ng-ding
- gp-saml-gui
- gpclient
- grilo-plugins
- grimblast
- haskellPackages.gi-nm
- hdrop
- hyprland
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprfocus
- hyprlandPlugins.hyprspace
- hyprmoncfg
- hyprpanel
- hyprshade
- hyprshell
- hyprshot
- ifwifi
- input-leap
- ivpn-service
- jami
- kara
- kde-rounded-corners
- kdePackages.accounts-qml-module (qt6Packages.accounts-qml-module)
- kdePackages.accounts-qt (qt6Packages.accounts-qt)
- kdePackages.akonadi
- kdePackages.akonadi-calendar
- kdePackages.akonadi-calendar-tools
- kdePackages.akonadi-contacts
- kdePackages.akonadi-import-wizard
- kdePackages.akonadi-mime
- kdePackages.akonadi-search
- kdePackages.akonadiconsole
- kdePackages.akregator
- kdePackages.calendarsupport
- kdePackages.dynamic-workspaces
- kdePackages.eventviews
- kdePackages.grantlee-editor
- kdePackages.incidenceeditor
- kdePackages.kaccounts-integration
- kdePackages.kaccounts-providers
- kdePackages.kaddressbook
- kdePackages.kalarm
- kdePackages.karousel
- kdePackages.kdeconnect-kde
- kdePackages.kdepim-addons
- kdePackages.kdepim-runtime
- kdePackages.kdeplasma-addons
- kdePackages.kgpg
- kdePackages.kinfocenter
- kdePackages.kio-gdrive
- kdePackages.kleopatra
- kdePackages.kmail
- kdePackages.kmail-account-wizard
- kdePackages.koi
- kdePackages.kongress
- kdePackages.kontact
- kdePackages.korganizer
- kdePackages.kosmindoormap
- kdePackages.kpublictransport
- kdePackages.krohnkite
- kdePackages.kscreen
- kdePackages.ksystemstats
- kdePackages.ktrip
- kdePackages.kup
- kdePackages.kwin
- kdePackages.kwin-x11
- kdePackages.kzones
- kdePackages.libgravatar
- kdePackages.libksieve
- kdePackages.libqtdbusmock (qt6Packages.libqtdbusmock)
- kdePackages.libqtdbustest (qt6Packages.libqtdbustest)
- kdePackages.mailcommon
- kdePackages.mailimporter
- kdePackages.mbox-importer
- kdePackages.merkuro
- kdePackages.messagelib
- kdePackages.networkmanager-qt
- kdePackages.pim-data-exporter
- kdePackages.pim-sieve-editor
- kdePackages.pimcommon
- kdePackages.plasma-bigscreen
- kdePackages.plasma-browser-integration
- kdePackages.plasma-desktop
- kdePackages.plasma-login-manager
- kdePackages.plasma-mobile
- kdePackages.plasma-nm
- kdePackages.plasma-pa
- kdePackages.plasma-pass
- kdePackages.plasma-sdk
- kdePackages.plasma-setup
- kdePackages.plasma-vault
- kdePackages.plasma-workspace
- kdePackages.plasma5support
- kdePackages.powerdevil
- kdePackages.qmenumodel (qt6Packages.qmenumodel)
- kdePackages.qrca
- kdePackages.sierra-breeze-enhanced (qt6Packages.sierra-breeze-enhanced)
- kdePackages.wacomtablet
- kdePackages.xdg-desktop-portal-kde
- kdePackages.zanshin
- kmymoney
- kwin-script-geometry-change
- labwc
- libayatana-common
- libei
- libnma
- libnma-gtk4
- libsForQt5.accounts-qml-module
- libsForQt5.accounts-qt
- libsForQt5.libqtdbusmock
- libsForQt5.libqtdbustest
- libsForQt5.qmenumodel
- linux-router
- linux-router-without-wifi
- linux-wifi-hotspot
- localsearch
- solaar (logitech-udev-rules)
- lomiri-qt6.gmenuharness
- lomiri-qt6.lomiri-action-api
- lomiri-qt6.lomiri-api
- lomiri-qt6.lomiri-app-launch
- lomiri-qt6.lomiri-content-hub
- lomiri-qt6.lomiri-download-manager
- lomiri-qt6.lomiri-indicator-network
- lomiri-qt6.lomiri-thumbnailer
- lomiri-qt6.lomiri-ui-extras
- lomiri-qt6.lomiri-ui-toolkit
- lomiri-qt6.lomiri-url-dispatcher
- lomiri-qt6.morph-browser
- lomiri.gmenuharness
- lomiri.libusermetrics
- lomiri.lomiri
- lomiri.lomiri-action-api
- lomiri.lomiri-api
- lomiri.lomiri-app-launch
- lomiri.lomiri-calculator-app
- lomiri.lomiri-calendar-app
- lomiri.lomiri-camera-app
- lomiri.lomiri-clock-app
- lomiri.lomiri-content-hub
- lomiri.lomiri-docviewer-app
- lomiri.lomiri-download-manager
- lomiri.lomiri-filemanager-app
- lomiri.lomiri-gallery-app
- lomiri.lomiri-history-service
- lomiri.lomiri-indicator-datetime
- lomiri.lomiri-indicator-network
- lomiri.lomiri-mediaplayer-app
- lomiri.lomiri-music-app
- lomiri.lomiri-notifications
- lomiri.lomiri-polkit-agent
- lomiri.lomiri-push-qml
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-telephony-service
- lomiri.lomiri-terminal-app
- lomiri.lomiri-thumbnailer
- lomiri.lomiri-ui-extras
- lomiri.lomiri-ui-toolkit
- lomiri.lomiri-url-dispatcher
- lomiri.qtmir
- lomiri.teleports
- lomiri.u1db-qt
- mango
- marble-shell-theme
- mate-applets
- mate-panel-with-applets
- mate-power-manager
- mate-tweak
- matrix-gtk-theme
- mir
- mir_2_15
- miracle-wm
- miriway
- mixxx
- mojave-gtk-theme
- mozillavpn
- muffin
- mutter
- mutter48 (pantheon.mutter)
- nautilus
- nautilus-open-any-terminal
- nautilus-open-in-blackbox
- nautilus-python
- nemo-fileroller
- nemo-with-extensions
- networkmanager
- networkmanager-fortisslvpn
- networkmanager-iodine
- networkmanager-l2tp
- networkmanager-openconnect
- networkmanager-openvpn
- networkmanager-ssh
- networkmanager-sstp
- networkmanager-strongswan
- networkmanager-vpnc
- networkmanager_dmenu
- networkmanagerapplet
- nmgui
- nordic
- nordvpn
- nwg-panel
- openconnect
- openconnect_openssl
- openresolv
- pantheon-tweaks
- pantheon.elementary-greeter
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-monitor
- pantheon.elementary-onboarding
- pantheon.elementary-session-settings
- pantheon.elementary-settings-daemon
- pantheon.elementary-shortcut-overlay
- pantheon.file-roller-contract
- pantheon.gala
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-bluetooth
- pantheon.switchboard-plug-keyboard
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-plug-network
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.switchboard-plug-security-privacy
- pantheon.switchboard-with-plugs
- pantheon.wingpanel
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-a11y
- pantheon.wingpanel-indicator-bluetooth
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-indicator-keyboard
- pantheon.wingpanel-indicator-network
- pantheon.wingpanel-indicator-nightlight
- pantheon.wingpanel-indicator-notifications
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-indicator-sound
- pantheon.wingpanel-quick-settings
- pantheon.wingpanel-with-indicators
- papers
- phoc
- phosh
- phosh-mobile-settings
- plasma-panel-colorizer
- plasma-panel-spacer-extended
- power-profiles-daemon
- pritunl-client
- proton-vpn
- proton-vpn-cli
- python313Packages.nmcli
- python313Packages.proton-vpn-api-core
- python313Packages.proton-vpn-daemon
- python313Packages.python-dbusmock
- python313Packages.qtile
- python313Packages.qtile-bonsai
- python313Packages.qtile-extras
- python314Packages.nmcli
- python314Packages.proton-vpn-api-core
- python314Packages.proton-vpn-daemon
- python314Packages.python-dbusmock
- python314Packages.qtile
- python314Packages.qtile-bonsai
- python314Packages.qtile-extras
- rmenu
- rofi-network-manager
- rofi-vpn
- rosenpass-tools
- scenefx
- selinux-sandbox (selinuxPackages.selinux-sandbox)
- streamcontroller
- strongswan
- strongswanNM
- strongswanTNC
- strongswanTPM
- sway
- sway-contrib.grimshot
- sway-unwrapped
- swayfx
- swayfx-unwrapped
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
- themechanger
- tinywl
- tokyonight-gtk-theme
- totem
- ubports-click
- update-resolv-conf
- upower
- utterly-nord-plasma
- vimix-gtk-themes
- vpnc
- vpnc-scripts
- vscode
- vscode-fhs
- vscode-with-extensions
- vscodium
- vscodium-fhs
- wayback-x11
- waybar
- waybox
- wayfire
- wayfirePlugins.wayfire-plugins-extra
- wayfirePlugins.wcm
- wayfirePlugins.wf-shell
- waytrogen
- waywall
- wemeet
- weston
- wgnord
- wifi-qr
- wingpanel-indicator-namarupa
- wio
- wireguard-tools
- wlprop
- wlroots_0_19
- wlroots_0_20
- x11docker
- xdg-desktop-portal
- xdg-desktop-portal-gnome
- xdg-desktop-portal-gtk
- xdg-desktop-portal-hyprland
- xdg-desktop-portal-luminous
- xdg-desktop-portal-phosh
- xdg-desktop-portal-shana
- xdg-desktop-portal-termfilechooser
- xdg-desktop-portal-xapp
- xfce4-power-manager
- xfce4-systemload-plugin
- xfce4-weather-plugin
- xwayland
- xwayland-run
- xwayland-satellite

---
### `aarch64-darwin`

  :white_check_mark: 3 packages built:

- darwin.linux-builder
- darwin.linux-builder-x86_64
- openresolv

---

Error logs: `x86_64-linux`

hyprlandPlugins.hyprgrass
<pre>FAILED: [code=1] src/libhyprgrass.so.p/main.cpp.o
g++ -Isrc/libhyprgrass.so.p -Isrc -I../src -I/nix/store/pbzgchn23vmdkmivs8qxz0898ga7iv72-wf-touch-0-unstable-2021-03-19-dev/include -I/nix/store/2xxrdqqlppc2bl9h08f68lg0kqlsywl9-glm-1.0.3/include -I/nix/store/mwwr9pw1xqar6a725mnkw3fl5iahyj1m-pixman-0.46.4/include/pixman-1 -I/nix/store/jfpi1m8gd1bqxp9wpq9z1vzmqz4p4zq2-libinput-1.31.3-dev/include -I/nix/store/57ssz1lf4v7brl30xxqm37apdna6b89k-wayland-1.25.0-dev/include -I/nix/store/nq8wv0fc40q5cc5z6lf8m1c8czmx5rl7-libxkbcommon-1.13.1-dev/include -I/nix/store/jl06f30bsw7ya4qvlpawjqx23x52hm62-libdrm-2.4.133-dev/include -I/nix/store/jl06f30bsw7ya4qvlpawjqx23x52hm62-libdrm-2.4.133-dev/include/libdrm -I/nix/store/gi0bxmcnyspv9lb2vyc43wwchhl1j9vp-hyprland-0.55.4-dev/include -I/nix/store/gi0bxmcnyspv9lb2vyc43wwchhl1j9vp-hyprland-0.55.4-dev/include/hyprland/protocols -I/nix/store/gi0bxmcnyspv9lb2vyc43wwchhl1j9vp-hyprland-0.55.4-dev/include/hyprland -I/nix/store/gi0bxmcnyspv9lb2vyc43wwchhl1j9vp-hyprland-0.55.4-dev/include/hyprland/src -I/nix/store/fqn0brryf8ilg1d770anyp2aj35dgway-aquamarine-0.12.1-dev/include -I/nix/store/y2cka2k1abp4nk8ysgn4pz1n225dxd1s-cairo-1.18.4-dev/include/cairo -I/nix/store/nim1mngh64k267l8s1bpbr2ckfhvgrcn-freetype-2.14.3-dev/include/freetype2 -I/nix/store/nim1mngh64k267l8s1bpbr2ckfhvgrcn-freetype-2.14.3-dev/include -I/nix/store/il518c89y8ng0x1arnj61mja1nf2jr8p-libxcb-1.17.0-dev/include -I/nix/store/jif454cjpqvqyna5hs80ic1zk4vll3yz-hyprcursor-0.1.13-dev/include -I/nix/store/nzpjgv8x8i0rbma8drmcyn4pfvdxkg34-hyprgraphics-0.5.1-dev/include -I/nix/store/lbjxssbpqic1xy8d1pcybd3wl52msa80-hyprlang-0.6.8-dev/include -I/nix/store/ibfx1nkpw02vwjiysmam730mj7idm10d-hyprutils-0.13.1-dev/include -I/nix/store/n9fv9547pkwrg2g6anlz1p85rjj3yb9b-libglvnd-1.7.0-dev/include -I/nix/store/986s39c08rd8wrcfsphmbwlhak7sy4cv-libxcb-errors-1.0.1-dev/include -I/nix/store/bq9svwz4h6265m5ijvbc2gjim67asmfi-libxcb-wm-0.4.2-dev/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++23 -fPIC -DWLR_USE_UNSTABLE -MD -MQ src/libhyprgrass.so.p/main.cpp.o -MF src/libhyprgrass.so.p/main.cpp.o.d -o src/libhyprgrass.so.p/main.cpp.o -c ../src/main.cpp
In file included from ../src/main.cpp:1:
../src/GestureManager.hpp:7:10: fatal error: hyprland/src/config/ConfigDataValues.hpp: No such file or directory
    7 | #include &lt;hyprland/src/config/ConfigDataValues.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
[5/14] Compiling C++ object src/libhyprgrass.so.p/GestureManager.cpp.o
FAILED: [code=1] src/libhyprgrass.so.p/GestureManager.cpp.o
g++ -Isrc/libhyprgrass.so.p -Isrc -I../src -I/nix/store/pbzgchn23vmdkmivs8qxz0898ga7iv72-wf-touch-0-unstable-2021-03-19-dev/include -I/nix/store/2xxrdqqlppc2bl9h08f68lg0kqlsywl9-glm-1.0.3/include -I/nix/store/mwwr9pw1xqar6a725mnkw3fl5iahyj1m-pixman-0.46.4/include/pixman-1 -I/nix/store/jfpi1m8gd1bqxp9wpq9z1vzmqz4p4zq2-libinput-1.31.3-dev/include -I/nix/store/57ssz1lf4v7brl30xxqm37apdna6b89k-wayland-1.25.0-dev/include -I/nix/store/nq8wv0fc40q5cc5z6lf8m1c8czmx5rl7-libxkbcommon-1.13.1-dev/include -I/nix/store/jl06f30bsw7ya4qvlpawjqx23x52hm62-libdrm-2.4.133-dev/include -I/nix/store/jl06f30bsw7ya4qvlpawjqx23x52hm62-libdrm-2.4.133-dev/include/libdrm -I/nix/store/gi0bxmcnyspv9lb2vyc43wwchhl1j9vp-hyprland-0.55.4-dev/include -I/nix/store/gi0bxmcnyspv9lb2vyc43wwchhl1j9vp-hyprland-0.55.4-dev/include/hyprland/protocols -I/nix/store/gi0bxmcnyspv9lb2vyc43wwchhl1j9vp-hyprland-0.55.4-dev/include/hyprland -I/nix/store/gi0bxmcnyspv9lb2vyc43wwchhl1j9vp-hyprland-0.55.4-dev/include/hyprland/src -I/nix/store/fqn0brryf8ilg1d770anyp2aj35dgway-aquamarine-0.12.1-dev/include -I/nix/store/y2cka2k1abp4nk8ysgn4pz1n225dxd1s-cairo-1.18.4-dev/include/cairo -I/nix/store/nim1mngh64k267l8s1bpbr2ckfhvgrcn-freetype-2.14.3-dev/include/freetype2 -I/nix/store/nim1mngh64k267l8s1bpbr2ckfhvgrcn-freetype-2.14.3-dev/include -I/nix/store/il518c89y8ng0x1arnj61mja1nf2jr8p-libxcb-1.17.0-dev/include -I/nix/store/jif454cjpqvqyna5hs80ic1zk4vll3yz-hyprcursor-0.1.13-dev/include -I/nix/store/nzpjgv8x8i0rbma8drmcyn4pfvdxkg34-hyprgraphics-0.5.1-dev/include -I/nix/store/lbjxssbpqic1xy8d1pcybd3wl52msa80-hyprlang-0.6.8-dev/include -I/nix/store/ibfx1nkpw02vwjiysmam730mj7idm10d-hyprutils-0.13.1-dev/include -I/nix/store/n9fv9547pkwrg2g6anlz1p85rjj3yb9b-libglvnd-1.7.0-dev/include -I/nix/store/986s39c08rd8wrcfsphmbwlhak7sy4cv-libxcb-errors-1.0.1-dev/include -I/nix/store/bq9svwz4h6265m5ijvbc2gjim67asmfi-libxcb-wm-0.4.2-dev/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++23 -fPIC -DWLR_USE_UNSTABLE -MD -MQ src/libhyprgrass.so.p/GestureManager.cpp.o -MF src/libhyprgrass.so.p/GestureManager.cpp.o.d -o src/libhyprgrass.so.p/GestureManager.cpp.o -c ../src/GestureManager.cpp
In file included from ../src/GestureManager.cpp:1:
../src/GestureManager.hpp:7:10: fatal error: hyprland/src/config/ConfigDataValues.hpp: No such file or directory
    7 | #include &lt;hyprland/src/config/ConfigDataValues.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
[6/14] Compiling C++ object src/gestures/libgestures.a.p/Actions.cpp.o
[7/14] Compiling C++ object src/gestures/test/test-gestures.p/MockGestureManager.cpp.o
[8/14] Compiling C++ object src/gestures/libgestures.a.p/Gestures.cpp.o
[9/14] Compiling C++ object src/gestures/test/test-gestures.p/test.cpp.o
ninja: build stopped: subcommand failed.</pre>

hyprlandPlugins.hyprsplit
<pre>      |                                 ^~~~~~~~~~~~~~
../src/main.cpp:506:32: warning: &#x27;bool HyprlandAPI::addConfigValue(void*, const std::string&amp;, const Hyprlang::CConfigValue&amp;)&#x27; is deprecated [-Wdeprecated-declarations]
  506 |     HyprlandAPI::addConfigValue(PHANDLE, &quot;plugin:hyprsplit:persistent_workspaces&quot;, Hyprlang::INT{0});
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/gi0bxmcnyspv9lb2vyc43wwchhl1j9vp-hyprland-0.55.4-dev/include/hyprland/src/plugins/PluginAPI.hpp:140:33: note: declared here
  140 |     APICALL [[deprecated]] bool addConfigValue(HANDLE handle, const std::string&amp; name, const Hyprlang::CConfigValue&amp; value);
      |                                 ^~~~~~~~~~~~~~
../src/main.cpp: In function &#x27;void pluginExit()&#x27;:
../src/main.cpp:539:23: error: &#x27;g_pConfigManager&#x27; was not declared in this scope; did you mean &#x27;g_pInputManager&#x27;?
  539 |         std::erase_if(g_pConfigManager-&gt;m_workspaceRules, [](SWorkspaceRule const&amp; rule) { return rule.layoutopts.contains(&quot;hyprsplit&quot;); });
      |                       ^~~~~~~~~~~~~~~~
      |                       g_pInputManager
../src/main.cpp: In lambda function:
../src/main.cpp:539:99: error: invalid use of incomplete type &#x27;const struct SWorkspaceRule&#x27;
  539 |         std::erase_if(g_pConfigManager-&gt;m_workspaceRules, [](SWorkspaceRule const&amp; rule) { return rule.layoutopts.contains(&quot;hyprsplit&quot;); });
      |                                                                                                   ^~~~
/nix/store/gi0bxmcnyspv9lb2vyc43wwchhl1j9vp-hyprland-0.55.4-dev/include/hyprland/src/Compositor.hpp:19:8: note: forward declaration of &#x27;struct SWorkspaceRule&#x27;
   19 | struct SWorkspaceRule;
      |        ^~~~~~~~~~~~~~
ninja: build stopped: subcommand failed.</pre>

hyprlandPlugins.imgborders
<pre>                 from /nix/store/gi0bxmcnyspv9lb2vyc43wwchhl1j9vp-hyprland-0.55.4-dev/include/hyprland/src/plugins/PluginAPI.hpp:23:
/nix/store/ibfx1nkpw02vwjiysmam730mj7idm10d-hyprutils-0.13.1-dev/include/hyprutils/memory/UniquePtr.hpp: In instantiation of &#x27;Hyprutils::Memory::CUniquePointer&lt;T&gt; Hyprutils::Memory::makeUnique(Args&amp;&amp; ...) [with U = CImgBorderPassElement; Args = {CImgBorderPassElement::SData&amp;}]&#x27;:
/build/source/ImgBorder.cpp:56:70:   required from here
   56 |   g_pHyprRenderer-&gt;m_renderPass.add(makeUnique&lt;CImgBorderPassElement&gt;(data));
      |                                     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~
/nix/store/ibfx1nkpw02vwjiysmam730mj7idm10d-hyprutils-0.13.1-dev/include/hyprutils/memory/UniquePtr.hpp:137:38: error: invalid new-expression of abstract class type &#x27;CImgBorderPassElement&#x27;
  137 |             return CUniquePointer&lt;U&gt;(new U(std::forward&lt;Args&gt;(args)...));
      |                                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /build/source/ImgBorder.cpp:2:
/build/source/ImgBorderPassElement.hpp:11:7: note:   because the following virtual functions are pure within &#x27;CImgBorderPassElement&#x27;:
   11 | class CImgBorderPassElement : public IPassElement {
      |       ^~~~~~~~~~~~~~~~~~~~~
In file included from /build/source/ImgBorderPassElement.hpp:4:
/nix/store/gi0bxmcnyspv9lb2vyc43wwchhl1j9vp-hyprland-0.55.4-dev/include/hyprland/src/render/pass/PassElement.hpp:31:33: note:     &#x27;virtual ePassElementType IPassElement::type()&#x27;
   31 |     virtual ePassElementType    type()                = 0;
      |                                 ^~~~
make[2]: *** [CMakeFiles/imgborders.dir/build.make:135: CMakeFiles/imgborders.dir/main.cpp.o] Error 1
make[2]: *** [CMakeFiles/imgborders.dir/build.make:79: CMakeFiles/imgborders.dir/ImgBorder.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/imgborders.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

---

Error logs: `aarch64-linux`

hyprlandPlugins.hyprgrass
<pre>../src/TouchVisualizer.cpp: In member function &#x27;void Visualizer::onTouchUp(ITouch::SUpEvent)&#x27;:
../src/TouchVisualizer.cpp:70:59: error: &#x27;class CCompositor&#x27; has no member named &#x27;m_lastMonitor&#x27;
   70 |     g_pCompositor-&gt;scheduleFrameForMonitor(g_pCompositor-&gt;m_lastMonitor.lock());
      |                                                           ^~~~~~~~~~~~~
../src/TouchVisualizer.cpp: In member function &#x27;void Visualizer::onTouchMotion(ITouch::SMotionEvent)&#x27;:
../src/TouchVisualizer.cpp:74:57: error: &#x27;class CCompositor&#x27; has no member named &#x27;m_lastMonitor&#x27;
   74 |     auto mon                           = g_pCompositor-&gt;m_lastMonitor.lock();
      |                                                         ^~~~~~~~~~~~~
../src/TouchVisualizer.cpp:75:100: error: no match for &#x27;operator=&#x27; (operand types are &#x27;std::unordered_map&lt;int, FingerPos&gt;::mapped_type&#x27; {aka &#x27;FingerPos&#x27;} and &#x27;&lt;brace-enclosed initializer list&gt;&#x27;)
   75 |     this-&gt;finger_positions[ev.touchID] = {ev.pos * mon-&gt;m_pixelSize + mon-&gt;m_position, std::nullopt};
      |                                                                                                    ^
../src/TouchVisualizer.cpp:75:100: note: there are 2 candidates
../src/TouchVisualizer.hpp:5:8: note: candidate 1: &#x27;constexpr FingerPos&amp; FingerPos::operator=(const FingerPos&amp;)&#x27;
    5 | struct FingerPos {
      |        ^~~~~~~~~
../src/TouchVisualizer.hpp:5:8: note: no known conversion for argument 1 from &#x27;&lt;brace-enclosed initializer list&gt;&#x27; to &#x27;const FingerPos&amp;&#x27;
../src/TouchVisualizer.hpp:5:8: note: candidate 2: &#x27;constexpr FingerPos&amp; FingerPos::operator=(FingerPos&amp;&amp;)&#x27;
../src/TouchVisualizer.hpp:5:8: note: no known conversion for argument 1 from &#x27;&lt;brace-enclosed initializer list&gt;&#x27; to &#x27;FingerPos&amp;&amp;&#x27;
[11/14] Compiling C++ object src/gestures/test/test-gestures.p/test.cpp.o
ninja: build stopped: subcommand failed.</pre>

hyprlandPlugins.hyprsplit
<pre>      |                                 ^~~~~~~~~~~~~~
../src/main.cpp:506:32: warning: &#x27;bool HyprlandAPI::addConfigValue(void*, const std::string&amp;, const Hyprlang::CConfigValue&amp;)&#x27; is deprecated [-Wdeprecated-declarations]
  506 |     HyprlandAPI::addConfigValue(PHANDLE, &quot;plugin:hyprsplit:persistent_workspaces&quot;, Hyprlang::INT{0});
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/vbbf3p8wfx0bpjsm4z9jn3931hnr734c-hyprland-0.55.4-dev/include/hyprland/src/plugins/PluginAPI.hpp:140:33: note: declared here
  140 |     APICALL [[deprecated]] bool addConfigValue(HANDLE handle, const std::string&amp; name, const Hyprlang::CConfigValue&amp; value);
      |                                 ^~~~~~~~~~~~~~
../src/main.cpp: In function &#x27;void pluginExit()&#x27;:
../src/main.cpp:539:23: error: &#x27;g_pConfigManager&#x27; was not declared in this scope; did you mean &#x27;g_pInputManager&#x27;?
  539 |         std::erase_if(g_pConfigManager-&gt;m_workspaceRules, [](SWorkspaceRule const&amp; rule) { return rule.layoutopts.contains(&quot;hyprsplit&quot;); });
      |                       ^~~~~~~~~~~~~~~~
      |                       g_pInputManager
../src/main.cpp: In lambda function:
../src/main.cpp:539:99: error: invalid use of incomplete type &#x27;const struct SWorkspaceRule&#x27;
  539 |         std::erase_if(g_pConfigManager-&gt;m_workspaceRules, [](SWorkspaceRule const&amp; rule) { return rule.layoutopts.contains(&quot;hyprsplit&quot;); });
      |                                                                                                   ^~~~
/nix/store/vbbf3p8wfx0bpjsm4z9jn3931hnr734c-hyprland-0.55.4-dev/include/hyprland/src/Compositor.hpp:19:8: note: forward declaration of &#x27;struct SWorkspaceRule&#x27;
   19 | struct SWorkspaceRule;
      |        ^~~~~~~~~~~~~~
ninja: build stopped: subcommand failed.</pre>

hyprlandPlugins.imgborders
<pre>/nix/store/0ma31nc9rmblz8hqf19v9v9b7hlh38v6-hyprutils-0.13.1-dev/include/hyprutils/memory/UniquePtr.hpp: In instantiation of &#x27;Hyprutils::Memory::CUniquePointer&lt;T&gt; Hyprutils::Memory::makeUnique(Args&amp;&amp; ...) [with U = CImgBorderPassElement; Args = {CImgBorderPassElement::SData&amp;}]&#x27;:
/build/source/ImgBorder.cpp:56:70:   required from here
   56 |   g_pHyprRenderer-&gt;m_renderPass.add(makeUnique&lt;CImgBorderPassElement&gt;(data));
      |                                     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~
/nix/store/0ma31nc9rmblz8hqf19v9v9b7hlh38v6-hyprutils-0.13.1-dev/include/hyprutils/memory/UniquePtr.hpp:137:38: error: invalid new-expression of abstract class type &#x27;CImgBorderPassElement&#x27;
  137 |             return CUniquePointer&lt;U&gt;(new U(std::forward&lt;Args&gt;(args)...));
      |                                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /build/source/ImgBorder.cpp:2:
/build/source/ImgBorderPassElement.hpp:11:7: note:   because the following virtual functions are pure within &#x27;CImgBorderPassElement&#x27;:
   11 | class CImgBorderPassElement : public IPassElement {
      |       ^~~~~~~~~~~~~~~~~~~~~
In file included from /build/source/ImgBorderPassElement.hpp:4:
/nix/store/vbbf3p8wfx0bpjsm4z9jn3931hnr734c-hyprland-0.55.4-dev/include/hyprland/src/render/pass/PassElement.hpp:31:33: note:     &#x27;virtual ePassElementType IPassElement::type()&#x27;
   31 |     virtual ePassElementType    type()                = 0;
      |                                 ^~~~
make[2]: *** [CMakeFiles/imgborders.dir/build.make:93: CMakeFiles/imgborders.dir/ImgBorderPassElement.cpp.o] Error 1
make[2]: *** [CMakeFiles/imgborders.dir/build.make:79: CMakeFiles/imgborders.dir/ImgBorder.cpp.o] Error 1
make[2]: *** [CMakeFiles/imgborders.dir/build.make:135: CMakeFiles/imgborders.dir/main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/imgborders.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

river
<pre>pkg-config libevdev --cflags --libs
pkg-config libinput --cflags --libs
pkg-config wayland-server --cflags --libs
pkg-config wlroots-0.20 --cflags --libs
pkg-config xkbcommon --cflags --libs
pkg-config pixman-1 --cflags --libs
/nix/store/bbiv2qappz75wwplpckfl9r6wmzs9ply-zig-0.16.0/bin/zig build-exe -fno-llvm -fno-lld -I/nix/store/4mf3r28qhamgi7aww4p2mnhjsfdrjawj-libevdev-1.13.6/include/libevdev-1.0/ -L/nix/store/4mf3r28qhamgi7aww4p2mnhjsfdrjawj-libevdev-1.13.6/lib -levdev -I/nix/store/2fp6malxy1ndbf8khr3f58bbd5ckjxdr-libinput-1.31.3-dev/include -L/nix/store/mbbi8jw70zci8bsx9id6xqj6rj4nvh8f-libinput-1.31.3/lib -linput -I/nix/store/rfrm3kvrb0fv5b9fii8lba25gkv247lq-wayland-1.25.0-dev/include -L/nix/store/b32x1znx76qpwnj8kr3h60cyzxsdk7x9-wayland-1.25.0/lib -lwayland-server -lm -I/nix/store/ng1ry5x4h1602dcg0ha5473wyzg9f7my-wlroots-0.20.1/include/wlroots-0.20 -L/nix/store/ng1ry5x4h1602dcg0ha5473wyzg9f7my-wlroots-0.20.1/lib -lwlroots-0.20 -I/nix/store/0fwivsa38kwg1k32j21g8q4rmv95xyzw-libxkbcommon-1.13.1-dev/include -L/nix/store/nk7ixrcw7r2sm7v01842zxbr3v8bhkgg-libxkbcommon-1.13.1/lib -lxkbcommon -I/nix/store/vnxv0czb3h0nvy71imnjw2wc1k3x4p8n-pixman-0.46.4/include/pixman-1 -L/nix/store/vnxv0czb3h0nvy71imnjw2wc1k3x4p8n-pixman-0.46.4/lib -lpixman-1 -cflags -std=c99 -O2 -- /build/source/river/wlroots_log_wrapper.c -fno-strip -fno-omit-frame-pointer -OReleaseSafe -target native-native -mcpu baseline --dep build_options --dep wayland --dep xkbcommon --dep pixman --dep wlroots --dep flags --dep slotmap --dep c -Mroot=/build/source/river/main.zig -Mbuild_options=.zig-cache/c/f3f43aadaba5d0498dde7f4b62729136/options.zig -Mwayland=.zig-cache/o/c75d2c7043b64cb258c7a15b47e52b78/wayland.zig -Mxkbcommon=/nix/store/0f8ajbwc9sb8vlirc7rp1bwzl0wk38wg-zig-packages/xkbcommon-0.4.0-VDqIe0i2AgDRsok2GpMFYJ8SVhQS10_PI2M_CnHXsJJZ/src/xkbcommon.zig -Mpixman=/nix/store/0f8ajbwc9sb8vlirc7rp1bwzl0wk38wg-zig-packages/pixman-0.3.0-LClMnz2VAAAs7QSCGwLimV5VUYx0JFnX5xWU6HwtMuDX/pixman.zig -I/nix/store/ng1ry5x4h1602dcg0ha5473wyzg9f7my-wlroots-0.20.1/include/wlroots-0.20 -target native-native -mcpu baseline --dep wayland --dep xkbcommon --dep pixman -Mwlroots=/nix/store/0f8ajbwc9sb8vlirc7rp1bwzl0wk38wg-zig-packages/wlroots-0.20.1-jmOlcqNVBAB3uB5oqBTzpRlwu-FmMyyZMVAWCe5kmcSt/src/wlroots.zig -Mflags=/build/source/common/flags.zig -Mslotmap=/build/source/common/slotmap.zig -I/nix/store/4mf3r28qhamgi7aww4p2mnhjsfdrjawj-libevdev-1.13.6/include/libevdev-1.0/ -I/nix/store/2fp6malxy1ndbf8khr3f58bbd5ckjxdr-libinput-1.31.3-dev/include -OReleaseSafe -target native-native -mcpu baseline --dep c_builtins --dep helpers -Mc=.zig-cache/o/7ae11922f589aa01612c02d796263df5/c.zig -Mc_builtins=/nix/store/0f8ajbwc9sb8vlirc7rp1bwzl0wk38wg-zig-packages/translate_c-0.0.0-Q_BUWlX1BgCD1wo6uo97prlp9VJ4gxAjwN_vZ7nsSjGN/lib/c_builtins.zig -Mhelpers=/nix/store/0f8ajbwc9sb8vlirc7rp1bwzl0wk38wg-zig-packages/translate_c-0.0.0-Q_BUWlX1BgCD1wo6uo97prlp9VJ4gxAjwN_vZ7nsSjGN/lib/helpers.zig -lc --cache-dir .zig-cache --global-cache-dir /build/tmp.Vvzmg2erDu --name river --zig-lib-dir /nix/store/bbiv2qappz75wwplpckfl9r6wmzs9ply-zig-0.16.0/lib/zig/ -fno-PIE --listen=-
install
(0mq(B install river
   (0mq(B compile exe river ReleaseSafe native-native failure
error: process terminated with signal KILL
failed command: /nix/store/bbiv2qappz75wwplpckfl9r6wmzs9ply-zig-0.16.0/bin/zig build-exe -fno-llvm -fno-lld -I/nix/store/4mf3r28qhamgi7aww4p2mnhjsfdrjawj-libevdev-1.13.6/include/libevdev-1.0/ -L/nix/store/4mf3r28qhamgi7aww4p2mnhjsfdrjawj-libevdev-1.13.6/lib -levdev -I/nix/store/2fp6malxy1ndbf8khr3f58bbd5ckjxdr-libinput-1.31.3-dev/include -L/nix/store/mbbi8jw70zci8bsx9id6xqj6rj4nvh8f-libinput-1.31.3/lib -linput -I/nix/store/rfrm3kvrb0fv5b9fii8lba25gkv247lq-wayland-1.25.0-dev/include -L/nix/store/b32x1znx76qpwnj8kr3h60cyzxsdk7x9-wayland-1.25.0/lib -lwayland-server -lm -I/nix/store/ng1ry5x4h1602dcg0ha5473wyzg9f7my-wlroots-0.20.1/include/wlroots-0.20 -L/nix/store/ng1ry5x4h1602dcg0ha5473wyzg9f7my-wlroots-0.20.1/lib -lwlroots-0.20 -I/nix/store/0fwivsa38kwg1k32j21g8q4rmv95xyzw-libxkbcommon-1.13.1-dev/include -L/nix/store/nk7ixrcw7r2sm7v01842zxbr3v8bhkgg-libxkbcommon-1.13.1/lib -lxkbcommon -I/nix/store/vnxv0czb3h0nvy71imnjw2wc1k3x4p8n-pixman-0.46.4/include/pixman-1 -L/nix/store/vnxv0czb3h0nvy71imnjw2wc1k3x4p8n-pixman-0.46.4/lib -lpixman-1 -cflags -std=c99 -O2 -- /build/source/river/wlroots_log_wrapper.c -fno-strip -fno-omit-frame-pointer -OReleaseSafe -target native-native -mcpu baseline --dep build_options --dep wayland --dep xkbcommon --dep pixman --dep wlroots --dep flags --dep slotmap --dep c -Mroot=/build/source/river/main.zig -Mbuild_options=.zig-cache/c/f3f43aadaba5d0498dde7f4b62729136/options.zig -Mwayland=.zig-cache/o/c75d2c7043b64cb258c7a15b47e52b78/wayland.zig -Mxkbcommon=/nix/store/0f8ajbwc9sb8vlirc7rp1bwzl0wk38wg-zig-packages/xkbcommon-0.4.0-VDqIe0i2AgDRsok2GpMFYJ8SVhQS10_PI2M_CnHXsJJZ/src/xkbcommon.zig -Mpixman=/nix/store/0f8ajbwc9sb8vlirc7rp1bwzl0wk38wg-zig-packages/pixman-0.3.0-LClMnz2VAAAs7QSCGwLimV5VUYx0JFnX5xWU6HwtMuDX/pixman.zig -I/nix/store/ng1ry5x4h1602dcg0ha5473wyzg9f7my-wlroots-0.20.1/include/wlroots-0.20 -target native-native -mcpu baseline --dep wayland --dep xkbcommon --dep pixman -Mwlroots=/nix/store/0f8ajbwc9sb8vlirc7rp1bwzl0wk38wg-zig-packages/wlroots-0.20.1-jmOlcqNVBAB3uB5oqBTzpRlwu-FmMyyZMVAWCe5kmcSt/src/wlroots.zig -Mflags=/build/source/common/flags.zig -Mslotmap=/build/source/common/slotmap.zig -I/nix/store/4mf3r28qhamgi7aww4p2mnhjsfdrjawj-libevdev-1.13.6/include/libevdev-1.0/ -I/nix/store/2fp6malxy1ndbf8khr3f58bbd5ckjxdr-libinput-1.31.3-dev/include -OReleaseSafe -target native-native -mcpu baseline --dep c_builtins --dep helpers -Mc=.zig-cache/o/7ae11922f589aa01612c02d796263df5/c.zig -Mc_builtins=/nix/store/0f8ajbwc9sb8vlirc7rp1bwzl0wk38wg-zig-packages/translate_c-0.0.0-Q_BUWlX1BgCD1wo6uo97prlp9VJ4gxAjwN_vZ7nsSjGN/lib/c_builtins.zig -Mhelpers=/nix/store/0f8ajbwc9sb8vlirc7rp1bwzl0wk38wg-zig-packages/translate_c-0.0.0-Q_BUWlX1BgCD1wo6uo97prlp9VJ4gxAjwN_vZ7nsSjGN/lib/helpers.zig -lc --cache-dir .zig-cache --global-cache-dir /build/tmp.Vvzmg2erDu --name river --zig-lib-dir /nix/store/bbiv2qappz75wwplpckfl9r6wmzs9ply-zig-0.16.0/lib/zig/ -fno-PIE --listen=-

Build Summary: 35/38 steps succeeded (1 failed)
install transitive failure
(0mq(B install river transitive failure
   (0mq(B compile exe river ReleaseSafe native-native failure

error: the following build command failed with exit code 1:
.zig-cache/o/76d1ca5e0d6a960a1edc5a1322cdf35d/build /nix/store/bbiv2qappz75wwplpckfl9r6wmzs9ply-zig-0.16.0/bin/zig /nix/store/bbiv2qappz75wwplpckfl9r6wmzs9ply-zig-0.16.0/lib/zig /build/source .zig-cache /build/tmp.Vvzmg2erDu --seed 0x90dca630 -Z6da3fb932c9682d6 -j20 --system -Dman-pages -Dxwayland -Dcpu=baseline --release=safe --verbose</pre>

river-classic
<pre>error: process terminated with signal KILL
failed command: /nix/store/bbiv2qappz75wwplpckfl9r6wmzs9ply-zig-0.16.0/bin/zig build-exe -fno-llvm -fno-lld -I/nix/store/rfrm3kvrb0fv5b9fii8lba25gkv247lq-wayland-1.25.0-dev/include -L/nix/store/b32x1znx76qpwnj8kr3h60cyzxsdk7x9-wayland-1.25.0/lib -lwayland-client -lm -fno-strip -fno-omit-frame-pointer -OReleaseSafe -target native-native -mcpu baseline --dep build_options --dep flags --dep wayland -Mroot=/build/source/rivertile/main.zig -Mbuild_options=.zig-cache/c/7fcb487a70ab224df8caa0fac289f9ad/options.zig -Mflags=/build/source/common/flags.zig -Mwayland=.zig-cache/o/6552b2518da76093f5ed45b185bf5721/wayland.zig -lc --cache-dir .zig-cache --global-cache-dir /build/tmp.MKqyFwqXcq --name rivertile --zig-lib-dir /nix/store/bbiv2qappz75wwplpckfl9r6wmzs9ply-zig-0.16.0/lib/zig/ -fno-PIE --listen=-

install
(0mq(B install river
   (0mq(B compile exe river ReleaseSafe native-native failure
error: process terminated with signal KILL
failed command: /nix/store/bbiv2qappz75wwplpckfl9r6wmzs9ply-zig-0.16.0/bin/zig build-exe -fno-llvm -fno-lld -I/nix/store/4mf3r28qhamgi7aww4p2mnhjsfdrjawj-libevdev-1.13.6/include/libevdev-1.0/ -L/nix/store/4mf3r28qhamgi7aww4p2mnhjsfdrjawj-libevdev-1.13.6/lib -levdev -I/nix/store/2fp6malxy1ndbf8khr3f58bbd5ckjxdr-libinput-1.31.3-dev/include -L/nix/store/mbbi8jw70zci8bsx9id6xqj6rj4nvh8f-libinput-1.31.3/lib -linput -I/nix/store/rfrm3kvrb0fv5b9fii8lba25gkv247lq-wayland-1.25.0-dev/include -L/nix/store/b32x1znx76qpwnj8kr3h60cyzxsdk7x9-wayland-1.25.0/lib -lwayland-server -lm -I/nix/store/ng1ry5x4h1602dcg0ha5473wyzg9f7my-wlroots-0.20.1/include/wlroots-0.20 -L/nix/store/ng1ry5x4h1602dcg0ha5473wyzg9f7my-wlroots-0.20.1/lib -lwlroots-0.20 -I/nix/store/0fwivsa38kwg1k32j21g8q4rmv95xyzw-libxkbcommon-1.13.1-dev/include -L/nix/store/nk7ixrcw7r2sm7v01842zxbr3v8bhkgg-libxkbcommon-1.13.1/lib -lxkbcommon -I/nix/store/vnxv0czb3h0nvy71imnjw2wc1k3x4p8n-pixman-0.46.4/include/pixman-1 -L/nix/store/vnxv0czb3h0nvy71imnjw2wc1k3x4p8n-pixman-0.46.4/lib -lpixman-1 -cflags -std=c99 -O2 -- /build/source/river/wlroots_log_wrapper.c -fno-strip -fno-omit-frame-pointer -OReleaseSafe -target native-native -mcpu baseline --dep build_options --dep wayland --dep xkbcommon --dep pixman --dep wlroots --dep flags --dep globber --dep c -Mroot=/build/source/river/main.zig -Mbuild_options=.zig-cache/c/7fcb487a70ab224df8caa0fac289f9ad/options.zig -Mwayland=.zig-cache/o/6552b2518da76093f5ed45b185bf5721/wayland.zig -Mxkbcommon=/nix/store/nmaylm0q5ch3j8izrrcrrkqnks2svqmi-zig-packages/xkbcommon-0.3.0-VDqIe3K9AQB2fG5ZeRcMC9i7kfrp5m2rWgLrmdNn9azr/src/xkbcommon.zig -Mpixman=/nix/store/nmaylm0q5ch3j8izrrcrrkqnks2svqmi-zig-packages/pixman-0.3.0-LClMnz2VAAAs7QSCGwLimV5VUYx0JFnX5xWU6HwtMuDX/pixman.zig -I/nix/store/ng1ry5x4h1602dcg0ha5473wyzg9f7my-wlroots-0.20.1/include/wlroots-0.20 -target native-native -mcpu baseline --dep wayland --dep xkbcommon --dep pixman -Mwlroots=/nix/store/nmaylm0q5ch3j8izrrcrrkqnks2svqmi-zig-packages/wlroots-0.20.1-jmOlcqNVBAB3uB5oqBTzpRlwu-FmMyyZMVAWCe5kmcSt/src/wlroots.zig -Mflags=/build/source/common/flags.zig -Mglobber=/build/source/common/globber.zig -I/nix/store/4mf3r28qhamgi7aww4p2mnhjsfdrjawj-libevdev-1.13.6/include/libevdev-1.0/ -I/nix/store/2fp6malxy1ndbf8khr3f58bbd5ckjxdr-libinput-1.31.3-dev/include -OReleaseSafe -target native-native -mcpu baseline --dep c_builtins --dep helpers -Mc=.zig-cache/o/fa12e8a3b38c2f6921d4b1667553bace/c.zig -Mc_builtins=/nix/store/nmaylm0q5ch3j8izrrcrrkqnks2svqmi-zig-packages/translate_c-0.0.0-Q_BUWvP1BgCjAk6PWv5286tOlvzD9-X-NkuTzh0KxY0Q/lib/c_builtins.zig -Mhelpers=/nix/store/nmaylm0q5ch3j8izrrcrrkqnks2svqmi-zig-packages/translate_c-0.0.0-Q_BUWvP1BgCjAk6PWv5286tOlvzD9-X-NkuTzh0KxY0Q/lib/helpers.zig -lc --cache-dir .zig-cache --global-cache-dir /build/tmp.MKqyFwqXcq --name river --zig-lib-dir /nix/store/bbiv2qappz75wwplpckfl9r6wmzs9ply-zig-0.16.0/lib/zig/ -fno-PIE --listen=-

Build Summary: 37/44 steps succeeded (3 failed)
install transitive failure
(0tq(B install river transitive failure
(0x(B  (0mq(B compile exe river ReleaseSafe native-native failure
(0tq(B install riverctl transitive failure
(0x(B  (0mq(B compile exe riverctl ReleaseSafe native-native failure
(0mq(B install rivertile transitive failure
   (0mq(B compile exe rivertile ReleaseSafe native-native failure

error: the following build command failed with exit code 1:
.zig-cache/o/be8fdfc73079992827dacab2cd21743f/build /nix/store/bbiv2qappz75wwplpckfl9r6wmzs9ply-zig-0.16.0/bin/zig /nix/store/bbiv2qappz75wwplpckfl9r6wmzs9ply-zig-0.16.0/lib/zig /build/source .zig-cache /build/tmp.MKqyFwqXcq --seed 0x22af97d4 -Zf45fa7fd87b5d6b4 -j20 --system -Dman-pages -Dxwayland -Dcpu=baseline --release=safe --verbose</pre>
