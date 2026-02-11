From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtraceevent: 1.8.7 -> 1.9
Date: Wed, 11 Feb 2026 15:01:57 +0000
Message-ID: <489391.c3885017704@nixpkgs.nixlore.dev>
In-Reply-To: <489391@nixpkgs.nixlore.dev>
References: <489391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489391#issuecomment-3885017704
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 489391`
Commit: `03a0701f675dca391c7ecbcad0006432860bec2b`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- chatty
- libgdata
- libgdata.dev
- libgdata.installedTests

  :x: 7 packages failed to build:

- blivet-gui
- blivet-gui.dist
- python313Packages.blivet
- python313Packages.blivet.dist
- python314Packages.blivet
- python314Packages.blivet.dist
- spaceFM

  :white_check_mark: 194 packages built:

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
- calls
- calls.devdoc
- cantata
- cargo-flamegraph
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
- rasdaemon.inject (error-inject.edac-inject)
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
- hotspot
- hyprpanel
- kdePackages.qodeassist-plugin (qt6Packages.qodeassist-plugin)
- kernelshark
- libblockdev
- libblockdev.dev
- libblockdev.devdoc
- libblockdev.python
- libmsgraph
- libmsgraph.dev
- libmsgraph.devdoc
- libndctl
- libndctl.dev
- libndctl.man
- libtraceevent
- libtraceevent.dev
- libtraceevent.devman
- libtraceevent.doc
- libtracefs
- libtracefs.dev
- libtracefs.devman
- libtracefs.doc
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
- perf
- perf.debug
- phosh
- phosh-mobile-settings
- planify
- plasticity
- qtcreator
- qtcreator.dev
- rapid-photo-downloader
- rapid-photo-downloader.dist
- rapidraw
- rasdaemon
- rasdaemon.dev
- rasdaemon.man
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip)
- rocmPackages.mivisionx-cpu
- swaynotificationcenter
- swaysettings
- themechanger
- tokyonight-gtk-theme
- totem
- trace-cmd
- trace-cmd.dev
- trace-cmd.devman
- trace-cmd.lib
- trace-cmd.man
- udiskie
- udiskie.dist
- udisks
- udisks.dev
- udisks.devdoc
- udisks.man
- uftrace
- uftraceFull
- usbimager
- usermount
- valent
- vifm-full
- vimix-gtk-themes

---

Error logs: `x86_64-linux`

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
