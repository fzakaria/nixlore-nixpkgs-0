From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use systemdLibs for GNOME components
Date: Sun, 04 Oct 2026 18:35:41 +0000
Message-ID: <569808.c5983123098@nixpkgs.nixlore.dev>
In-Reply-To: <569808@nixpkgs.nixlore.dev>
References: <569808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569808#issuecomment-5983123098
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 569808`
Commit: [`b3be5911c1275ad055a74ab708075c4c86b7b27d`](https://github.com/NixOS/nixpkgs/commit/b3be5911c1275ad055a74ab708075c4c86b7b27d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b3be5911c1275ad055a74ab708075c4c86b7b27d..pull/569808/head))
Merge: [`a0976446cc36e765ce280d2f139e1c2ea6e784f6`](https://github.com/NixOS/nixpkgs/commit/a0976446cc36e765ce280d2f139e1c2ea6e784f6)

Logs: https://github.com/drupol/nixpkgs-review-gha/actions/runs/37220723571/attempts/1

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- lomiri.lomiri-history-service
- lomiri.lomiri-telephony-service

  :white_check_mark: 122 packages built:

- adapta-gtk-theme
- beyond-identity
- almanah
- ayatana-indicator-session
- budgie-analogue-clock-applet
- budgie-desktop
- budgie-desktop-with-plugins
- budgie-gsettings-overrides
- budgie-session
- budgie-systemmonitor-applet
- budgie-user-indicator-redux
- cheese
- budgie-control-center
- bitwarden-desktop
- cinnamon-gsettings-overrides
- code-nautilus
- collision
- cinnamon-screensaver
- eiciel
- file-roller
- gcr_3
- gdm
- geary
- cinnamon
- github-desktop
- gnome-applets
- gnome-browser-connector
- gnome-builder
- dropbox-cli
- gnome-desktop-testing
- gnome-disk-utility
- gnome-control-center
- gnome-flashback
- gnome-initial-setup
- gnome-keyring
- gnome-logs
- gnome-music
- gnome-packagekit
- gnome-panel
- gnome-panel-with-modules
- gnome-remote-desktop
- gnome-session
- gnome-session-ctl
- gnome-settings-daemon
- gnome-settings-daemon48 (pantheon.gnome-settings-daemon)
- gnome-shell
- gnome-system-monitor
- gnome-terminal
- gnome-tweaks
- gnome.nixos-gsettings-overrides
- gnome-boxes
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnome-firmware
- grilo-plugins
- gnomeExtensions.gtk4-desktop-icons-ng-ding
- libcryptui
- localsearch
- insync-nautilus
- mutter
- mutter48 (pantheon.mutter)
- nautilus
- nautilus-open-any-terminal
- nautilus-open-in-blackbox
- nautilus-python
- nemo-fileroller
- nemo-seahorse
- nemo-with-extensions
- networkmanager-openconnect
- pan
- marble-shell-theme
- gnomeExtensions.desktop-icons-ng-ding
- pantheon-tweaks
- pantheon.elementary-monitor
- pantheon.elementary-onboarding
- pantheon.elementary-greeter
- pantheon.elementary-settings-daemon
- pantheon.elementary-shortcut-overlay
- pantheon.elementary-gsettings-schemas
- pantheon.gala
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-bluetooth
- pantheon.switchboard-plug-keyboard
- pantheon.switchboard-plug-mouse-touchpad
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
- pantheon.file-roller-contract
- pantheon.elementary-session-settings
- phosh
- pinentry-gnome3
- rygel
- seahorse
- phosh-mobile-settings
- shotwell
- surf
- surf-display
- sysprof
- themechanger
- totem
- vala-language-server
- vscode-extensions.prince781.vala
- wingpanel-indicator-namarupa
- xdg-desktop-portal-gtk
- pinentry-all
- streamcontroller

---
### `aarch64-linux`

  :x: 107 packages failed to build:

- adapta-gtk-theme
- almanah
- bitwarden-desktop
- budgie-analogue-clock-applet
- budgie-desktop-with-plugins
- budgie-gsettings-overrides
- budgie-systemmonitor-applet
- budgie-user-indicator-redux
- budgie-desktop
- cheese
- budgie-control-center
- cinnamon
- code-nautilus
- collision
- eiciel
- file-roller
- gcr_3
- gdm
- geary
- github-desktop
- gnome-applets
- cinnamon-screensaver
- cinnamon-gsettings-overrides
- gnome-browser-connector
- gnome-control-center
- gnome-builder
- gnome-boxes
- gnome-initial-setup
- gnome-keyring
- gnome-music
- gnome-panel
- gnome-flashback
- gnome-shell
- gnome-session
- gnome-terminal
- gnome-tweaks
- gnome.nixos-gsettings-overrides
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnome-panel-with-modules
- grilo-plugins
- libcryptui
- localsearch
- lomiri.lomiri-history-service
- lomiri.lomiri-telephony-service
- marble-shell-theme
- mutter
- mutter48 (pantheon.mutter)
- nautilus
- nautilus-open-any-terminal
- nautilus-open-in-blackbox
- nautilus-python
- nemo-fileroller
- nemo-seahorse
- nemo-with-extensions
- gnomeExtensions.gtk4-desktop-icons-ng-ding
- pan
- pantheon-tweaks
- networkmanager-openconnect
- gnomeExtensions.desktop-icons-ng-ding
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-monitor
- pantheon.elementary-session-settings
- pantheon.elementary-settings-daemon
- pantheon.elementary-greeter
- pantheon.file-roller-contract
- pantheon.gala
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-bluetooth
- pantheon.switchboard-plug-keyboard
- pantheon.switchboard-plug-mouse-touchpad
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
- pantheon.elementary-onboarding
- phosh
- pantheon.elementary-shortcut-overlay
- phosh-mobile-settings
- rygel
- seahorse
- shotwell
- pinentry-gnome3
- surf
- surf-display
- themechanger
- totem
- vala-language-server
- vscode-extensions.prince781.vala
- wingpanel-indicator-namarupa
- pinentry-all
- streamcontroller

  :white_check_mark: 14 packages built:

- ayatana-indicator-session
- budgie-session
- gnome-desktop-testing
- gnome-disk-utility
- gnome-logs
- gnome-packagekit
- gnome-firmware
- gnome-remote-desktop
- gnome-session-ctl
- gnome-settings-daemon
- gnome-settings-daemon48 (pantheon.gnome-settings-daemon)
- gnome-system-monitor
- sysprof
- xdg-desktop-portal-gtk
