From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nilfs-utils: split man & dev outputs
Date: Fri, 23 Jan 2026 14:33:22 +0000
Message-ID: <483030.c3790522261@nixpkgs.nixlore.dev>
In-Reply-To: <483030@nixpkgs.nixlore.dev>
References: <483030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483030#issuecomment-3790522261
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 483030`
Commit: [`3cbd76e51f54186437ab9e16552d54ce26cc219d`](https://github.com/NixOS/nixpkgs/commit/3cbd76e51f54186437ab9e16552d54ce26cc219d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3cbd76e51f54186437ab9e16552d54ce26cc219d..pull/483030/head))
Merge: [`1aa35b28f4a03e6ce290e896076e1d72e722a12f`](https://github.com/NixOS/nixpkgs/commit/1aa35b28f4a03e6ce290e896076e1d72e722a12f)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/21286333262

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- chatty
- libgdata
- libgdata.dev
- libgdata.installedTests

  :x: 4 packages failed to build:

- calls
- calls.devdoc
- enlightenment.enlightenment
- spaceFM

  :white_check_mark: 172 packages built:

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
- calamares
- calamares-nixos
- calamares.debug
- cantata
- cheese
- cheese.devdoc
- cheese.man
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- clementine
- endeavour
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
- gparted-full
- grilo-plugins
- gvfs
- gvfs.debug
- hardinfo2
- hyprpanel
- kdePackages.kpmcore
- kdePackages.kpmcore.debug
- kdePackages.kpmcore.dev
- kdePackages.kpmcore.devtools
- kdePackages.partitionmanager
- kdePackages.partitionmanager.debug
- kdePackages.partitionmanager.dev
- kdePackages.partitionmanager.devtools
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
- nilfs-utils
- nilfs-utils.dev
- nilfs-utils.man
- ns-usbloader
- pantheon.elementary-calendar
- pantheon.elementary-greeter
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
- partclone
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
- unblob
- unblob.dist
- usbimager
- usermount
- valent
- vifm-full
- vimix-gtk-themes

---

Error logs: `x86_64-linux`

calls
<pre>[468/483] Linking target plugins/provider/tests/sip
[469/483] Linking target plugins/provider/tests/sdp-crypto
[470/483] Linking target plugins/provider/tests/srtp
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
buildPhase completed in 3 minutes 45 seconds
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

  :x: 6 packages failed to build:

- calls
- calls.devdoc
- enlightenment.enlightenment
- spaceFM
- unblob
- unblob.dist

  :white_check_mark: 168 packages built:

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
- calamares
- calamares-nixos
- calamares.debug
- cantata
- cheese
- cheese.devdoc
- cheese.man
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- clementine
- endeavour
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
- gparted-full
- grilo-plugins
- gvfs
- gvfs.debug
- hardinfo2
- hyprpanel
- kdePackages.kpmcore
- kdePackages.kpmcore.debug
- kdePackages.kpmcore.dev
- kdePackages.kpmcore.devtools
- kdePackages.partitionmanager
- kdePackages.partitionmanager.debug
- kdePackages.partitionmanager.dev
- kdePackages.partitionmanager.devtools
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
- nilfs-utils
- nilfs-utils.dev
- nilfs-utils.man
- ns-usbloader
- pantheon.elementary-calendar
- pantheon.elementary-greeter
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
- partclone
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

---

Error logs: `aarch64-linux`

calls
<pre>[468/483] Linking target plugins/provider/tests/sip
[469/483] Linking target plugins/provider/tests/sdp-crypto
[470/483] Linking target plugins/provider/tests/srtp
[471/483] Linking target tests/emergency-call-types
[472/483] Linking target tests/services/calls-dbus-server
[473/483] Linking target tests/util
[474/483] Linking target tests/manager
[475/483] Linking target tests/plugins
[476/483] Linking target tests/ui-call
[477/483] Linking target tests/ringer
[478/483] Linking target tests/settings
[479/483] Linking target tests/contacts
[480/483] Linking target tests/dbus
[481/483] Generating doc/man-gnome-calls with a custom command (wrapped by meson to capture output)
[482/483] Linking target doc/libcalls-doc.so
[483/483] Linking target tests/application
buildPhase completed in 2 minutes 25 seconds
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

unblob
<pre>tests/test_handlers.py: 1560 warnings
  /nix/store/ygzfhw5nxrn7qqfqmz2s9p6cikcjqqkh-python3-3.13.11/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=1834) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_handlers.py::test_all_handlers[archive.cpio.cpio_portable_ascii] - Failed:
FAILED tests/test_handlers.py::test_all_handlers[archive.cpio.cpio_portable_ascii_crc] - Failed:
FAILED tests/test_handlers.py::test_all_handlers[archive.cpio.cpio_portable_old_ascii] - Failed:
FAILED tests/test_handlers.py::test_all_handlers[archive.engeniustech.engenius] - Failed:
FAILED tests/test_handlers.py::test_all_handlers[archive.partclone] - Failed:
FAILED tests/test_handlers.py::test_all_handlers[archive.tar] - Failed:
FAILED tests/test_handlers.py::test_all_handlers[executable.elf.elf32] - Failed:
FAILED tests/test_handlers.py::test_all_handlers[executable.elf.elf64] - Failed:
FAILED tests/test_handlers.py::test_all_handlers[filesystem.android.erofs] - Failed:
FAILED tests/test_handlers.py::test_all_handlers[filesystem.iso9660] - Failed:
FAILED tests/test_handlers.py::test_all_handlers[filesystem.ntfs] - Failed:
FAILED tests/test_handlers.py::test_all_handlers[filesystem.ubi.ubi] - Failed:
FAILED tests/test_handlers.py::test_all_handlers[filesystem.yaffs] - Failed:
= 13 failed, 935 passed, 1 skipped, 1 deselected, 1560 warnings in 75.97s (0:01:15) =</pre>
