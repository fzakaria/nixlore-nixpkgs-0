From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upower: 1.90.6 -> 1.90.10; remove old patches
Date: Sun, 05 Oct 2025 19:03:56 +0000
Message-ID: <438833.c3369258520@nixpkgs.nixlore.dev>
In-Reply-To: <438833@nixpkgs.nixlore.dev>
References: <438833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438833#issuecomment-3369258520
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 438833`
Commit: [`b382ee61ef949028e95f9ccc4e1f274e939a050b`](https://github.com/NixOS/nixpkgs/commit/b382ee61ef949028e95f9ccc4e1f274e939a050b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b382ee61ef949028e95f9ccc4e1f274e939a050b..pull/438833/head))
Merge: [`54156b786895e8084eb7d7eaae476aa78f8c3726`](https://github.com/NixOS/nixpkgs/commit/54156b786895e8084eb7d7eaae476aa78f8c3726)

Logs: https://github.com/limwa/nixpkgs-review-gha/actions/runs/18262119662

---
### `x86_64-linux`

  :x: 12 packages failed to build:

- ayatana-indicator-session
- clight
- lomiri.lomiri
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-system-settings-unwrapped.dev
- pantheon.elementary-greeter
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-with-indicators

  :white_check_mark: 154 packages built:

- adapta-gtk-theme
- ags_1
- better-control
- budgie-analogue-clock-applet
- budgie-control-center
- budgie-control-center.debug
- budgie-desktop
- budgie-desktop-with-plugins
- budgie-desktop.dev
- budgie-desktop.man
- budgie-gsettings-overrides
- budgie-session
- budgie-session.debug
- budgie-session.man
- budgie-systemmonitor-applet
- budgie-user-indicator-redux
- cheese
- cheese.devdoc
- cheese.man
- cinnamon
- cinnamon-control-center
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- cinnamon-session
- cinnamon-settings-daemon
- cinnamon-settings-daemon.dev
- code-nautilus
- collision
- dropbox-cli
- dropbox-cli.nautilusExtension
- eiciel
- eiciel.nautilusExtension
- file-roller
- gnome-applets
- gnome-bluetooth
- gnome-bluetooth.dev
- gnome-bluetooth.devdoc
- gnome-bluetooth.man
- gnome-browser-connector
- gnome-control-center
- gnome-control-center.debug
- gnome-disk-utility
- gnome-flashback
- gnome-music
- gnome-panel-with-modules
- gnome-photos
- gnome-photos.installedTests
- gnome-power-manager
- gnome-session
- gnome-session.debug
- gnome-session.sessions
- gnome-settings-daemon
- gnome-settings-daemon46 (pantheon.gnome-settings-daemon)
- gnome-shell
- gnome-shell.debug
- gnome-shell.devdoc
- gnome-terminal
- gnome-tweaks
- gnome.nixos-gsettings-overrides
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.gsconnect.installedTests
- gnomeExtensions.gtk4-desktop-icons-ng-ding
- grilo-plugins
- hyprpanel
- insync-nautilus
- localsearch
- magpie
- magpie.debug
- magpie.dev
- magpie.devdoc
- marble-shell-theme
- mate.mate-applets
- mate.mate-panel-with-applets
- mate.mate-power-manager
- mate.mate-tweak
- mate.mate-tweak.dist
- matrix-gtk-theme
- mixxx
- mojave-gtk-theme
- monitor
- mutter
- mutter.debug
- mutter.dev
- mutter.devdoc
- mutter.man
- mutter46 (pantheon.mutter)
- mutter46.debug (pantheon.mutter.debug)
- mutter46.dev (pantheon.mutter.dev)
- mutter46.devdoc (pantheon.mutter.devdoc)
- mutter46.man (pantheon.mutter.man)
- nautilus
- nautilus-open-any-terminal
- nautilus-open-any-terminal.dist
- nautilus-open-in-blackbox
- nautilus-python
- nautilus-python.dev
- nautilus-python.devdoc
- nautilus-python.doc
- nautilus.dev
- nautilus.devdoc
- nemo-fileroller
- nemo-with-extensions
- opengamepadui
- pantheon-tweaks
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-onboarding
- pantheon.elementary-session-settings
- pantheon.elementary-shortcut-overlay
- pantheon.file-roller-contract
- pantheon.gala
- pantheon.switchboard-plug-bluetooth
- pantheon.switchboard-plug-keyboard
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.switchboard-plug-security-privacy
- pantheon.wingpanel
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
- papers
- papers.dev
- papers.devdoc
- phoc
- phosh
- phosh-mobile-settings
- power-profiles-daemon
- power-profiles-daemon.devdoc
- streamcontroller
- themechanger
- thermald
- thermald.devdoc
- tokyonight-gtk-theme
- totem
- upower
- upower.dev
- upower.devdoc
- upower.installedTests
- vimix-gtk-themes
- waybar
- wingpanel-indicator-ayatana
- wingpanel-indicator-namarupa
- xdg-desktop-portal-gtk
- xfce.xfce4-power-manager
- xfce.xfce4-power-manager.dev
- xfce.xfce4-systemload-plugin
- xfce.xfce4-weather-plugin

---
### `aarch64-linux`

  :x: 12 packages failed to build:

- ayatana-indicator-session
- clight
- lomiri.lomiri
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-system-settings-unwrapped.dev
- pantheon.elementary-greeter
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-with-indicators

  :white_check_mark: 148 packages built:

- adapta-gtk-theme
- ags_1
- better-control
- budgie-analogue-clock-applet
- budgie-control-center
- budgie-control-center.debug
- budgie-desktop
- budgie-desktop-with-plugins
- budgie-desktop.dev
- budgie-desktop.man
- budgie-gsettings-overrides
- budgie-session
- budgie-session.debug
- budgie-session.man
- budgie-systemmonitor-applet
- budgie-user-indicator-redux
- cheese
- cheese.devdoc
- cheese.man
- cinnamon
- cinnamon-control-center
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- cinnamon-session
- cinnamon-settings-daemon
- cinnamon-settings-daemon.dev
- code-nautilus
- collision
- eiciel
- eiciel.nautilusExtension
- file-roller
- gnome-applets
- gnome-bluetooth
- gnome-bluetooth.dev
- gnome-bluetooth.devdoc
- gnome-bluetooth.man
- gnome-browser-connector
- gnome-control-center
- gnome-control-center.debug
- gnome-disk-utility
- gnome-flashback
- gnome-music
- gnome-panel-with-modules
- gnome-photos
- gnome-photos.installedTests
- gnome-power-manager
- gnome-session
- gnome-session.debug
- gnome-session.sessions
- gnome-settings-daemon
- gnome-settings-daemon46 (pantheon.gnome-settings-daemon)
- gnome-shell
- gnome-shell.debug
- gnome-shell.devdoc
- gnome-terminal
- gnome-tweaks
- gnome.nixos-gsettings-overrides
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.gsconnect.installedTests
- gnomeExtensions.gtk4-desktop-icons-ng-ding
- grilo-plugins
- hyprpanel
- localsearch
- magpie
- magpie.debug
- magpie.dev
- magpie.devdoc
- marble-shell-theme
- mate.mate-applets
- mate.mate-panel-with-applets
- mate.mate-power-manager
- mate.mate-tweak
- mate.mate-tweak.dist
- matrix-gtk-theme
- mixxx
- mojave-gtk-theme
- monitor
- mutter
- mutter.debug
- mutter.dev
- mutter.devdoc
- mutter.man
- mutter46 (pantheon.mutter)
- mutter46.debug (pantheon.mutter.debug)
- mutter46.dev (pantheon.mutter.dev)
- mutter46.devdoc (pantheon.mutter.devdoc)
- mutter46.man (pantheon.mutter.man)
- nautilus
- nautilus-open-any-terminal
- nautilus-open-any-terminal.dist
- nautilus-open-in-blackbox
- nautilus-python
- nautilus-python.dev
- nautilus-python.devdoc
- nautilus-python.doc
- nautilus.dev
- nautilus.devdoc
- nemo-fileroller
- nemo-with-extensions
- pantheon-tweaks
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-onboarding
- pantheon.elementary-session-settings
- pantheon.elementary-shortcut-overlay
- pantheon.file-roller-contract
- pantheon.gala
- pantheon.switchboard-plug-bluetooth
- pantheon.switchboard-plug-keyboard
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.switchboard-plug-security-privacy
- pantheon.wingpanel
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
- papers
- papers.dev
- papers.devdoc
- phoc
- phosh
- phosh-mobile-settings
- power-profiles-daemon
- power-profiles-daemon.devdoc
- streamcontroller
- themechanger
- tokyonight-gtk-theme
- totem
- upower
- upower.dev
- upower.devdoc
- upower.installedTests
- vimix-gtk-themes
- waybar
- wingpanel-indicator-ayatana
- wingpanel-indicator-namarupa
- xdg-desktop-portal-gtk
- xfce.xfce4-power-manager
- xfce.xfce4-power-manager.dev
- xfce.xfce4-systemload-plugin
- xfce.xfce4-weather-plugin

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
