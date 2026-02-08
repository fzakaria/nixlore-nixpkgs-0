From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gptfdisk: split man output
Date: Sun, 08 Feb 2026 19:15:22 +0000
Message-ID: <488366.c3868013201@nixpkgs.nixlore.dev>
In-Reply-To: <488366@nixpkgs.nixlore.dev>
References: <488366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488366#issuecomment-3868013201
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 488366`
Commit: [`047aa1cba7d588a1ae7bed7cb0e7b39e24cba076`](https://github.com/NixOS/nixpkgs/commit/047aa1cba7d588a1ae7bed7cb0e7b39e24cba076) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/047aa1cba7d588a1ae7bed7cb0e7b39e24cba076..pull/488366/head))
Merge: [`d34f0ffb4ea633d9a25eb205374754fbc0f88c7a`](https://github.com/NixOS/nixpkgs/commit/d34f0ffb4ea633d9a25eb205374754fbc0f88c7a)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/21801990577

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- chatty
- libgdata
- libgdata.dev
- libgdata.installedTests

  :x: 9 packages failed to build:

- blivet-gui
- blivet-gui.dist
- calls
- calls.devdoc
- python313Packages.blivet
- python313Packages.blivet.dist
- python314Packages.blivet
- python314Packages.blivet.dist
- spaceFM

  :white_check_mark: 169 packages built:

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
- astal.mpris
- ayatana-indicator-datetime
- bubblemail
- bubblemail.dist
- budgie-control-center
- budgie-control-center.debug
- cantata
- cheese
- cheese.devdoc
- cheese.man
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- clementine
- cloud-init
- cloud-init.dist
- cloud-utils
- cloud-utils.guest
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
- gptfdisk
- gptfdisk.man
- grilo-plugins
- gvfs
- gvfs.debug
- hardinfo2
- hot-resize
- hyprpanel
- libblockdev
- libblockdev.dev
- libblockdev.devdoc
- libblockdev.python
- libmsgraph
- libmsgraph.dev
- libmsgraph.devdoc
- lomiri.lomiri-music-app
- lomiri.mediascanner2
- lomiri.mediascanner2.dev
- marble-shell-theme
- mate.mate-control-center
- mate.mate-panel-with-applets
- mate.mate-panel-with-applets.man
- mate.mate-settings-daemon-wrapped
- mate.mate-settings-daemon-wrapped.man
- mate.mate-utils
- mate.mate-utils.man
- matrix-gtk-theme
- mediawriter
- mojave-gtk-theme
- nemo
- nemo-fileroller
- nemo-preview
- nemo-python
- nemo-seahorse
- nemo-with-extensions
- nemo.dev
- nemo.man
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
- usbimager
- usermount
- valent
- vifm-full
- vimix-gtk-themes
- vmctl
- zpool-auto-expand-partitions

---

Error logs: `x86_64-linux`

calls
<pre>[468/483] Linking target plugins/provider/tests/sip
[469/483] Linking target plugins/provider/tests/srtp
[470/483] Linking target plugins/provider/tests/sdp-crypto
[471/483] Linking target tests/emergency-call-types
[472/483] Linking target tests/services/calls-dbus-server
[473/483] Linking target tests/util
[474/483] Linking target tests/manager
[475/483] Linking target tests/plugins
[476/483] Linking target tests/settings
[477/483] Linking target tests/ui-call
[478/483] Linking target tests/ringer
[479/483] Linking target tests/contacts
[480/483] Linking target tests/dbus
[481/483] Generating doc/man-gnome-calls with a custom command (wrapped by meson to capture output)
[482/483] Linking target doc/libcalls-doc.so
[483/483] Linking target tests/application
buildPhase completed in 4 minutes 1 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
bwrap: setting up uid map: Permission denied</pre>

spaceFM
<pre>./settings.h:453:45: note: expected &#x27;void (*)(void)&#x27; but argument is of type &#x27;void (*)(GtkMenuItem *, XSet *)&#x27; {aka &#x27;void (*)(struct _GtkMenuItem *, XSet *)&#x27;}
  453 | XSet* xset_set_cb( const char* name, void (*cb_func) (), gpointer cb_data );
      |                                      ~~~~~~~^~~~~~~~~~~
ptk/ptk-file-browser.c:1201:6: note: &#x27;on_status_middle_click_config&#x27; declared here
 1201 | void on_status_middle_click_config( GtkMenuItem *menuitem, XSet* set )
      |      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
ptk/ptk-file-browser.c:1247:33: error: passing argument 2 of &#x27;xset_set_cb&#x27; from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
 1247 |     xset_set_cb( &quot;status_hide&quot;, on_status_middle_click_config, set );
      |                                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                 |
      |                                 void (*)(GtkMenuItem *, XSet *) {aka void (*)(struct _GtkMenuItem *, XSet *)}
./settings.h:453:45: note: expected &#x27;void (*)(void)&#x27; but argument is of type &#x27;void (*)(GtkMenuItem *, XSet *)&#x27; {aka &#x27;void (*)(struct _GtkMenuItem *, XSet *)&#x27;}
  453 | XSet* xset_set_cb( const char* name, void (*cb_func) (), gpointer cb_data );
      |                                      ~~~~~~~^~~~~~~~~~~
ptk/ptk-file-browser.c:1201:6: note: &#x27;on_status_middle_click_config&#x27; declared here
 1201 | void on_status_middle_click_config( GtkMenuItem *menuitem, XSet* set )
      |      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
make[1]: *** [Makefile:1255: ptk/spacefm-ptk-file-browser.o] Error 1
make[1]: Leaving directory &#x27;/build/source/src&#x27;
make: *** [Makefile:507: all-recursive] Error 1</pre>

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
- spaceFM

  :white_check_mark: 167 packages built:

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
- astal.mpris
- ayatana-indicator-datetime
- bubblemail
- bubblemail.dist
- budgie-control-center
- budgie-control-center.debug
- cantata
- cheese
- cheese.devdoc
- cheese.man
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- clementine
- cloud-init
- cloud-init.dist
- cloud-utils
- cloud-utils.guest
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
- gptfdisk
- gptfdisk.man
- grilo-plugins
- gvfs
- gvfs.debug
- hardinfo2
- hot-resize
- hyprpanel
- libblockdev
- libblockdev.dev
- libblockdev.devdoc
- libblockdev.python
- libmsgraph
- libmsgraph.dev
- libmsgraph.devdoc
- lomiri.lomiri-music-app
- lomiri.mediascanner2
- lomiri.mediascanner2.dev
- marble-shell-theme
- mate.mate-control-center
- mate.mate-panel-with-applets
- mate.mate-panel-with-applets.man
- mate.mate-settings-daemon-wrapped
- mate.mate-settings-daemon-wrapped.man
- mate.mate-utils
- mate.mate-utils.man
- matrix-gtk-theme
- mediawriter
- mojave-gtk-theme
- nemo
- nemo-fileroller
- nemo-preview
- nemo-python
- nemo-seahorse
- nemo-with-extensions
- nemo.dev
- nemo.man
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
- usermount
- valent
- vifm-full
- vimix-gtk-themes
- vmctl
- zpool-auto-expand-partitions

---

Error logs: `aarch64-linux`

calls
<pre>[468/483] Linking target plugins/provider/tests/srtp
[469/483] Linking target plugins/provider/tests/sip
[470/483] Linking target plugins/provider/tests/sdp-crypto
[471/483] Linking target tests/emergency-call-types
[472/483] Linking target tests/manager
[473/483] Linking target tests/services/calls-dbus-server
[474/483] Linking target tests/util
[475/483] Linking target tests/plugins
[476/483] Linking target tests/ringer
[477/483] Linking target tests/ui-call
[478/483] Linking target tests/settings
[479/483] Linking target tests/contacts
[480/483] Generating doc/man-gnome-calls with a custom command (wrapped by meson to capture output)
[481/483] Linking target tests/dbus
[482/483] Linking target doc/libcalls-doc.so
[483/483] Linking target tests/application
buildPhase completed in 2 minutes 39 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
bwrap: setting up uid map: Permission denied</pre>

spaceFM
<pre>./settings.h:453:45: note: expected &#x27;void (*)(void)&#x27; but argument is of type &#x27;void (*)(GtkMenuItem *, XSet *)&#x27; {aka &#x27;void (*)(struct _GtkMenuItem *, XSet *)&#x27;}
  453 | XSet* xset_set_cb( const char* name, void (*cb_func) (), gpointer cb_data );
      |                                      ~~~~~~~^~~~~~~~~~~
ptk/ptk-file-browser.c:1201:6: note: &#x27;on_status_middle_click_config&#x27; declared here
 1201 | void on_status_middle_click_config( GtkMenuItem *menuitem, XSet* set )
      |      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
ptk/ptk-file-browser.c:1247:33: error: passing argument 2 of &#x27;xset_set_cb&#x27; from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
 1247 |     xset_set_cb( &quot;status_hide&quot;, on_status_middle_click_config, set );
      |                                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                 |
      |                                 void (*)(GtkMenuItem *, XSet *) {aka void (*)(struct _GtkMenuItem *, XSet *)}
./settings.h:453:45: note: expected &#x27;void (*)(void)&#x27; but argument is of type &#x27;void (*)(GtkMenuItem *, XSet *)&#x27; {aka &#x27;void (*)(struct _GtkMenuItem *, XSet *)&#x27;}
  453 | XSet* xset_set_cb( const char* name, void (*cb_func) (), gpointer cb_data );
      |                                      ~~~~~~~^~~~~~~~~~~
ptk/ptk-file-browser.c:1201:6: note: &#x27;on_status_middle_click_config&#x27; declared here
 1201 | void on_status_middle_click_config( GtkMenuItem *menuitem, XSet* set )
      |      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
make[1]: *** [Makefile:1255: ptk/spacefm-ptk-file-browser.o] Error 1
make[1]: Leaving directory &#x27;/build/source/src&#x27;
make: *** [Makefile:507: all-recursive] Error 1</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- cloud-utils
- cloud-utils.guest
- gptfdisk
- gptfdisk.man
