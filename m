From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvfs: remove libgcrypt dependency
Date: Sat, 24 Oct 2026 15:33:44 +0000
Message-ID: <578332.c6386076830@nixpkgs.nixlore.dev>
In-Reply-To: <578332@nixpkgs.nixlore.dev>
References: <578332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578332#issuecomment-6386076830
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 578332`
Commit: [`c0eaeb8a90d9762a47976cd03be006de33bc2b6a`](https://github.com/NixOS/nixpkgs/commit/c0eaeb8a90d9762a47976cd03be006de33bc2b6a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c0eaeb8a90d9762a47976cd03be006de33bc2b6a..pull/578332/head))
Merge: [`b1e24fde4c85c9adcd35f09a00842c3c1b54aef8`](https://github.com/NixOS/nixpkgs/commit/b1e24fde4c85c9adcd35f09a00842c3c1b54aef8)

Triggered by @Letgamer (62446107)
Logs: https://github.com/Letgamer/nixpkgs-review-gha/actions/runs/40101845066/attempts/1

---
### `x86_64-linux`
:x: 1 package failed to build:

- calls
:white_check_mark: 73 packages built:

- astal.mpris
- adapta-gtk-theme
- bubblemail
- chatty
- cheese
- ayatana-indicator-datetime
- almanah
- cinnamon
- clementine
- convey
- endeavour
- evolution
- evolution-data-server
- evolution-data-server-gtk4
- evolution-ews
- evolutionWithPlugins
- folks
- geary
- gitg
- gnome-applets
- gnome-browser-connector
- gnome-calendar
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- gnome-flashback
- gnome-contacts
- gnome-notes
- gnome-online-accounts
- gnome-online-accounts-gtk
- gnome-panel
- gnome-panel-with-modules
- gnome-session
- gnome-shell
- gnome-music
- gnome.gvfs
- gnome.nixos-gsettings-overrides
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- grilo-plugins
- gvfs
- libmsgraph
- marble-shell-theme
- nemo
- nemo-fileroller
- nemo-preview
- nemo-python
- nemo-seahorse
- nemo-with-extensions
- gnome-tweaks
- pantheon.elementary-calendar
- ns-usbloader
- pantheon.elementary-gsettings-schemas
- gnome-control-center
- pantheon.elementary-mail
- pantheon.elementary-tasks
- pantheon.switchboard-plug-onlineaccounts
- pantheon.elementary-session-settings
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-with-indicators
- pantheon.elementary-greeter
- planify
- phosh
- rapidraw
- stamp
- swaynotificationcenter
- themechanger
- tokyonight-gtk-theme
- phosh-mobile-settings
- totem
- valent
- plasticity

---
### `aarch64-linux`
:x: 1 package failed to build:

- calls
:white_check_mark: 72 packages built:

- astal.mpris
- adapta-gtk-theme
- almanah
- bubblemail
- chatty
- cheese
- cinnamon
- cinnamon-gsettings-overrides
- clementine
- convey
- cinnamon-screensaver
- evolution
- evolution-data-server
- evolution-data-server-gtk4
- evolution-ews
- evolutionWithPlugins
- folks
- geary
- gitg
- gnome-applets
- endeavour
- gnome-browser-connector
- gnome-contacts
- gnome-calendar
- gnome-flashback
- gnome-music
- gnome-notes
- gnome-online-accounts
- gnome-online-accounts-gtk
- gnome-panel
- gnome-panel-with-modules
- gnome-session
- gnome-shell
- gnome-tweaks
- gnome.gvfs
- gnome.nixos-gsettings-overrides
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- grilo-plugins
- gvfs
- libmsgraph
- marble-shell-theme
- nemo
- nemo-fileroller
- nemo-preview
- nemo-python
- nemo-seahorse
- nemo-with-extensions
- gnome-control-center
- pantheon.elementary-calendar
- ayatana-indicator-datetime
- ns-usbloader
- pantheon.elementary-mail
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-tasks
- pantheon.switchboard-plug-onlineaccounts
- pantheon.elementary-session-settings
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-with-indicators
- pantheon.elementary-greeter
- planify
- phosh
- stamp
- swaynotificationcenter
- phosh-mobile-settings
- tokyonight-gtk-theme
- totem
- valent
- themechanger
- rapidraw

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
