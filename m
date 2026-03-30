From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-25.11] GNOME updates 2026-01-05
Date: Mon, 30 Mar 2026 14:56:39 +0000
Message-ID: <504982.c4155706947@nixpkgs.nixlore.dev>
In-Reply-To: <504982@nixpkgs.nixlore.dev>
References: <504982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504982#issuecomment-4155706947
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504982`
Commit: [`89076658f368249d829e2f725e2221daa923257b`](https://github.com/NixOS/nixpkgs/commit/89076658f368249d829e2f725e2221daa923257b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/89076658f368249d829e2f725e2221daa923257b..pull/504982/head))
Merge: [`def1f88f3279888591f093f6ed3f19f18417df78`](https://github.com/NixOS/nixpkgs/commit/def1f88f3279888591f093f6ed3f19f18417df78)

Logs: https://github.com/axodentally/nixpkgs-review-gha/actions/runs/23745834443

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- chatty
- libgdata
- libgdata.dev
- libgdata.installedTests

  :x: 2 packages failed to build:

- calls
- calls.devdoc

  :white_check_mark: 170 packages built:

- adapta-gtk-theme
- almanah
- annotator
- ashpd-demo
- ayatana-indicator-datetime
- bluefish
- bubblemail
- bubblemail.dist
- budgie-control-center
- budgie-control-center.debug
- cheese
- cheese.devdoc
- cheese.man
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- endeavour
- evolution
- evolution-data-server
- evolution-data-server-gtk4
- evolution-data-server-gtk4.dev
- evolution-data-server.dev
- evolution-ews
- evolution.man
- evolutionWithPlugins
- folks
- folks.dev
- folks.devdoc
- fractal
- geary
- gnome-applets
- gnome-browser-connector
- gnome-calendar
- gnome-contacts
- gnome-control-center
- gnome-control-center.debug
- gnome-flashback
- gnome-maps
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
- gnome-sudoku
- gnome-terminal
- gnome-tweaks
- gnome.gvfs
- gnome.gvfs.debug
- gnome.nixos-gsettings-overrides
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.gsconnect.installedTests
- grilo-plugins
- gucharmap
- gucharmap.dev
- gucharmap.devdoc
- gucharmap.lib
- jogger
- konbucase
- libmsgraph
- libmsgraph.dev
- libmsgraph.devdoc
- libshumate
- libshumate.dev
- libshumate.devdoc
- lifeograph
- loupe
- marble-shell-theme
- mate.mate-applets
- mate.mate-applets.man
- mate.mate-panel-with-applets
- mate.mate-panel-with-applets.man
- mate.mate-tweak
- mate.mate-tweak.dist
- matrix-gtk-theme
- mojave-gtk-theme
- pantheon-tweaks
- pantheon.appcenter
- pantheon.elementary-calculator
- pantheon.elementary-calendar
- pantheon.elementary-camera
- pantheon.elementary-capnet-assist
- pantheon.elementary-dock
- pantheon.elementary-dock.dev
- pantheon.elementary-feedback
- pantheon.elementary-greeter
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-iconbrowser
- pantheon.elementary-mail
- pantheon.elementary-maps
- pantheon.elementary-monitor
- pantheon.elementary-music
- pantheon.elementary-notifications
- pantheon.elementary-onboarding
- pantheon.elementary-session-settings
- pantheon.elementary-shortcut-overlay
- pantheon.elementary-tasks
- pantheon.elementary-videos
- pantheon.epiphany
- pantheon.gala
- pantheon.granite7
- pantheon.granite7.dev
- pantheon.pantheon-agent-polkit
- pantheon.sideload
- pantheon.switchboard
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-applications
- pantheon.switchboard-plug-bluetooth
- pantheon.switchboard-plug-datetime
- pantheon.switchboard-plug-display
- pantheon.switchboard-plug-keyboard
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-plug-network
- pantheon.switchboard-plug-notifications
- pantheon.switchboard-plug-onlineaccounts
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.switchboard-plug-printers
- pantheon.switchboard-plug-security-privacy
- pantheon.switchboard-plug-sharing
- pantheon.switchboard-plug-sound
- pantheon.switchboard-plug-wacom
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
- pantheon.xdg-desktop-portal-pantheon
- paper-plane
- papers
- papers.dev
- papers.devdoc
- phosh
- phosh-mobile-settings
- planify
- shortwave
- swaynotificationcenter
- swaysettings
- taxi
- themechanger
- tokyonight-gtk-theme
- totem
- valent
- vimix-gtk-themes
- wingpanel-indicator-ayatana
- wingpanel-indicator-namarupa

---

Error logs: `x86_64-linux`

calls
<pre>[468/483] Linking target plugins/provider/tests/srtp
[469/483] Linking target plugins/provider/tests/media
[470/483] Linking target tests/emergency-call-types
[471/483] Linking target plugins/provider/tests/sdp-crypto
[472/483] Linking target tests/util
[473/483] Linking target tests/manager
[474/483] Linking target tests/services/calls-dbus-server
[475/483] Linking target tests/plugins
[476/483] Linking target tests/ui-call
[477/483] Linking target tests/settings
[478/483] Linking target tests/dbus
[479/483] Linking target tests/contacts
[480/483] Linking target tests/ringer
[481/483] Linking target doc/libcalls-doc.so
[482/483] Generating doc/man-gnome-calls with a custom command (wrapped by meson to capture output)
[483/483] Linking target tests/application
buildPhase completed in 4 minutes 27 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
bwrap: setting up uid map: Permission denied</pre>
