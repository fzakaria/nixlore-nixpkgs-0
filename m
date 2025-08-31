From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libei: 1.4.1 -> 1.5.0
Date: Sun, 31 Aug 2025 08:55:35 +0000
Message-ID: <438809.c3239929398@nixpkgs.nixlore.dev>
In-Reply-To: <438809@nixpkgs.nixlore.dev>
References: <438809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438809#issuecomment-3239929398
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 438809`
Commit: `d29e6dcda2b3a7c1bffcb8d9a7e37b21c1914845`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- hyprlandPlugins.hycov
- xmonad_log_applet

  :x: 7 packages failed to build:

- houdini
- mir
- mir.dev
- miracle-wm
- miriway
- nwg-panel
- nwg-panel.dist

  :white_check_mark: 244 packages built:

- adapta-gtk-theme
- bottles
- bottles-unwrapped
- budgie-analogue-clock-applet
- budgie-control-center
- budgie-control-center.debug
- budgie-desktop
- budgie-desktop-with-plugins
- budgie-desktop.dev
- budgie-desktop.man
- budgie-gsettings-overrides
- budgie-systemmonitor-applet
- budgie-user-indicator-redux
- cage
- cagebreak
- cambalache
- casilda
- casilda.dev
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- deskflow
- dwl
- dwl.man
- gamescope
- gdm
- gdm.debug
- gdm.dev
- gnome-applets
- gnome-browser-connector
- gnome-control-center
- gnome-control-center.debug
- gnome-flashback
- gnome-initial-setup
- gnome-panel
- gnome-panel-with-modules
- gnome-panel.dev
- gnome-panel.man
- gnome-remote-desktop
- gnome-session
- gnome-session.debug
- gnome-session.sessions
- gnome-shell
- gnome-shell.debug
- gnome-shell.devdoc
- gnome-tweaks
- gnome.nixos-gsettings-overrides
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.gsconnect.installedTests
- grimblast
- hdrop
- hyprland
- hyprland.dev
- hyprland.man
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprexpo
- hyprlandPlugins.hyprfocus
- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprscrolling
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.hyprtrails
- hyprlandPlugins.hyprwinwrap
- hyprlandPlugins.xtra-dispatchers
- hyprpanel
- hyprshade
- hyprshade.dist
- hyprshot
- input-leap
- kde-rounded-corners
- kdePackages.dynamic-workspaces
- kdePackages.karousel
- kdePackages.kdeplasma-addons
- kdePackages.kdeplasma-addons.debug
- kdePackages.kdeplasma-addons.dev
- kdePackages.kdeplasma-addons.devtools
- kdePackages.koi
- kdePackages.krohnkite
- kdePackages.kwin
- kdePackages.kwin-x11
- kdePackages.kwin-x11.debug
- kdePackages.kwin-x11.dev
- kdePackages.kwin-x11.devtools
- kdePackages.kwin.debug
- kdePackages.kwin.dev
- kdePackages.kwin.devtools
- kdePackages.kzones
- kdePackages.plasma-browser-integration
- kdePackages.plasma-browser-integration.debug
- kdePackages.plasma-browser-integration.dev
- kdePackages.plasma-browser-integration.devtools
- kdePackages.plasma-desktop
- kdePackages.plasma-desktop.debug
- kdePackages.plasma-desktop.dev
- kdePackages.plasma-desktop.devtools
- kdePackages.plasma-mobile
- kdePackages.plasma-mobile.debug
- kdePackages.plasma-mobile.dev
- kdePackages.plasma-mobile.devtools
- kdePackages.plasma-pa
- kdePackages.plasma-pa.debug
- kdePackages.plasma-pa.dev
- kdePackages.plasma-pa.devtools
- kdePackages.plasma-workspace
- kdePackages.plasma-workspace.debug
- kdePackages.plasma-workspace.dev
- kdePackages.plasma-workspace.devtools
- kdePackages.powerdevil
- kdePackages.powerdevil.debug
- kdePackages.powerdevil.dev
- kdePackages.powerdevil.devtools
- kdePackages.qwlroots
- kdePackages.sierra-breeze-enhanced
- kdePackages.waylib
- kdePackages.waylib.dev
- labwc
- labwc.doc
- labwc.man
- libei
- lomiri.lomiri
- lomiri.lomiri-session
- lomiri.qtmir
- lomiri.qtmir.dev
- marble-shell-theme
- mate.mate-gsettings-overrides
- mate.mate-wayland-session
- matrix-gtk-theme
- mir_2_15
- mir_2_15.dev
- mojave-gtk-theme
- monitor
- muffin
- muffin.dev
- muffin.man
- mutter
- mutter.debug
- mutter.dev
- mutter.devdoc
- mutter.man
- mutter46
- mutter46.debug
- mutter46.dev
- mutter46.devdoc
- mutter46.man
- nero-umu
- nordic
- nordic.sddm
- opengamepadui
- pantheon-tweaks
- pantheon.elementary-greeter
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-session-settings
- pantheon.elementary-shortcut-overlay
- pantheon.gala
- pantheon.switchboard-plug-bluetooth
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
- phoc
- phosh
- phosh-mobile-settings
- plasma-panel-colorizer
- plasma-panel-spacer-extended
- python312Packages.pywlroots
- python312Packages.pywlroots.dist
- python312Packages.qtile
- python312Packages.qtile-bonsai
- python312Packages.qtile-bonsai.dist
- python312Packages.qtile-extras
- python312Packages.qtile-extras.dist
- python312Packages.qtile.dist
- python313Packages.pywlroots
- python313Packages.pywlroots.dist
- python313Packages.qtile
- python313Packages.qtile-bonsai
- python313Packages.qtile-bonsai.dist
- python313Packages.qtile-extras
- python313Packages.qtile-extras.dist
- python313Packages.qtile.dist
- river
- river.man
- rivercarro
- scenefx
- sway
- sway-contrib.grimshot
- sway-contrib.grimshot.man
- sway-unwrapped
- swayfx
- swayfx-unwrapped
- themechanger
- tinywl
- tokyonight-gtk-theme
- utterly-nord-plasma
- vimix-gtk-themes
- wayback-x11
- waybox
- wayfire
- wayfire-with-plugins
- wayfirePlugins.firedecor
- wayfirePlugins.focus-request
- wayfirePlugins.wayfire-plugins-extra
- wayfirePlugins.wayfire-shadows
- wayfirePlugins.wcm
- wayfirePlugins.wf-shell
- wayfirePlugins.windecor
- wayfirePlugins.wwp-switcher
- waywall
- weston
- wingpanel-indicator-ayatana
- wingpanel-indicator-namarupa
- wio
- wlprop
- wlroots_0_17
- wlroots_0_17.examples
- wlroots_0_18
- wlroots_0_18.examples
- wlroots_0_19
- wlroots_0_19.examples
- x11docker
- xdg-desktop-portal-hyprland
- xwayland
- xwayland-run
- xwayland-run.man
- xwayland-satellite

---

Error logs: `x86_64-linux`

mir
<pre>[----------] Global test environment tear-down
[==========] 737 tests from 53 test suites ran. (44969 ms total)
[ PASSED ] 736 tests.
[ FAILED ] 1 test, listed below:
[ FAILED ] TestBounceKeys/TestDifferentDelays.subsequent_keys_rejected_if_in_within_delay/0, where GetParam() = 35ms

1 FAILED TEST

82/84 Test #75: mir_integration_tests ............................................................................................................   Passed   61.48 sec
83/84 Test #77: mir_unit_tests ...................................................................................................................   Passed  189.94 sec
84/84 Test  #4: wlcs .............................................................................................................................   Passed  281.48 sec

99% tests passed, 1 tests failed out of 84

Total Test time (real) = 281.51 sec

The following tests FAILED:
	 74 - miral-test-internal (Failed)
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>
