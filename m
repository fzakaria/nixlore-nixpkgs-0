From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [26.05] ntfs3g: 2026.2.25 -> 2026.7.7
Date: Thu, 16 Jul 2026 23:42:43 +0000
Message-ID: <542700.c4997502128@nixpkgs.nixlore.dev>
In-Reply-To: <542700@nixpkgs.nixlore.dev>
References: <542700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542700#issuecomment-4997502128
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 542700`
Commit: [`7ed1391ca515700dce269877f329c0ea3195f0e8`](https://github.com/NixOS/nixpkgs/commit/7ed1391ca515700dce269877f329c0ea3195f0e8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7ed1391ca515700dce269877f329c0ea3195f0e8..pull/542700/head))
Merge: [`8eb28d2f0baa0c68663b929f9a35dea916bdc32d`](https://github.com/NixOS/nixpkgs/commit/8eb28d2f0baa0c68663b929f9a35dea916bdc32d)

Logs: https://github.com/ryand56/nixpkgs-review-gha/actions/runs/29532433633

---
### `x86_64-linux`

  :fast_forward: 7 packages marked as broken and skipped:

- chatty
- libgdata
- libgdata.dev
- libgdata.installedTests
- ventoy-full
- ventoy-full-gtk
- ventoy-full-qt

  :x: 7 packages failed to build:

- calls
- calls.devdoc
- lomiri.lomiri-music-app
- lomiri.mediascanner2
- lomiri.mediascanner2.dev
- unblob
- unblob.dist

  :white_check_mark: 193 packages built:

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
- autopsy
- ayatana-indicator-datetime
- blivet-gui
- blivet-gui.dist
- bootiso
- bubblemail
- bubblemail.dist
- budgie-control-center
- budgie-control-center.debug
- calamares
- calamares-nixos
- calamares-nixos.debug
- calamares.debug
- cantata
- cheese
- cheese.devdoc
- cheese.man
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- clementine
- distrobuilder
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
- formatter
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
- nemo
- nemo-fileroller
- nemo-preview
- nemo-python
- nemo-seahorse
- nemo-with-extensions
- nemo.dev
- nemo.man
- ns-usbloader
- ntfs3g (ntfsprogs)
- ntfs3g.dev (ntfsprogs.dev)
- ntfs3g.doc (ntfsprogs.doc)
- ntfs3g.man (ntfsprogs.man)
- os-prober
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
- partclone
- phosh
- phosh-mobile-settings
- planify
- plasticity
- pmount
- python313Packages.blivet
- python313Packages.blivet.dist
- python314Packages.blivet
- python314Packages.blivet.dist
- rapid-photo-downloader
- rapid-photo-downloader.dist
- rapidraw
- swaynotificationcenter
- swaysettings
- testdisk
- testdisk-qt
- testdisk-qt.doc
- testdisk-qt.man
- testdisk.doc
- testdisk.man
- themechanger
- tokyonight-gtk-theme
- totem
- tparted
- udiskie
- udiskie.dist
- udisks
- udisks.dev
- udisks.devdoc
- udisks.man
- usbimager
- usermount
- valent
- veracrypt
- vifm-full
- vimix-gtk-themes
- wimlib
- wipefreespace
- woeusb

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
[476/483] Linking target tests/ui-call
[477/483] Linking target tests/settings
[478/483] Linking target tests/ringer
[479/483] Linking target tests/contacts
[480/483] Linking target tests/dbus
[481/483] Generating doc/man-gnome-calls with a custom command (wrapped by meson to capture output)
[482/483] Linking target doc/libcalls-doc.so
[483/483] Linking target tests/application
buildPhase completed in 1 minutes 54 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
bwrap: setting up uid map: Permission denied</pre>

lomiri.mediascanner2
<pre>[----------] 2 tests from SubtreeWatcherTest (12465 ms total)

[----------] Global test environment tear-down
[==========] 2 tests from 1 test suite ran. (12469 ms total)
[  PASSED  ] 1 test.
[  FAILED  ] 1 test, listed below:
[  FAILED  ] SubtreeWatcherTest.fallback_added_for_failed_extraction

 1 FAILED TEST

13/13 Test  #4: test_metadataextractor ...........   Passed   21.72 sec

92% tests passed, 1 tests failed out of 13

Total Test time (real) =  21.74 sec

The following tests FAILED:
	  5 - test_subtreewatcher (Failed)
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>

unblob
<pre>        finally:
            extractor.close()

        assert extractor.reports == []
        assert caught == []
&gt;       assert (tmp_path / &quot;extract&quot; / &quot;Vagrantfile&quot;).is_file()
E       AssertionError: assert False
E        +  where False = is_file()
E        +    where is_file = ((PosixPath(&#x27;/build/pytest-of-nixbld/pytest-0/test_extractall_ignores_gnu_ti0&#x27;) / &#x27;extract&#x27;) / &#x27;Vagrantfile&#x27;).is_file

tests/handlers/archive/test_tar.py:405: AssertionError
=============================== warnings summary ===============================
tests/test_handlers.py: 1364 warnings
  /nix/store/l9k0anq0z7zz81zcwy035jfwap9ga6rl-python3-3.13.13/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=1510) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/handlers/archive/test_tar.py::test_extractall_ignores_gnu_timestamp_prefix - AssertionError: assert False
= 1 failed, 1039 passed, 1 skipped, 4 deselected, 1364 warnings in 455.24s (0:07:35) =</pre>

---
### `aarch64-linux`

  :fast_forward: 7 packages marked as broken and skipped:

- chatty
- libgdata
- libgdata.dev
- libgdata.installedTests
- ventoy-full
- ventoy-full-gtk
- ventoy-full-qt

  :x: 4 packages failed to build:

- calls
- calls.devdoc
- unblob
- unblob.dist

  :white_check_mark: 183 packages built:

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
- calamares-nixos.debug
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
- formatter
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
- mate-control-center
- mate-panel-with-applets
- mate-settings-daemon-wrapped
- mate-settings-daemon-wrapped.man
- mate-utils
- mate-utils.man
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
- ntfs3g (ntfsprogs)
- ntfs3g.dev (ntfsprogs.dev)
- ntfs3g.doc (ntfsprogs.doc)
- ntfs3g.man (ntfsprogs.man)
- os-prober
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
- partclone
- phosh
- phosh-mobile-settings
- planify
- pmount
- rapid-photo-downloader
- rapid-photo-downloader.dist
- rapidraw
- swaynotificationcenter
- swaysettings
- testdisk
- testdisk-qt
- testdisk-qt.doc
- testdisk-qt.man
- testdisk.doc
- testdisk.man
- themechanger
- tokyonight-gtk-theme
- totem
- tparted
- udiskie
- udiskie.dist
- udisks
- udisks.dev
- udisks.devdoc
- udisks.man
- usermount
- valent
- veracrypt
- vifm-full
- vimix-gtk-themes
- wipefreespace

---

Error logs: `aarch64-linux`

calls
<pre>[468/483] Linking target plugins/provider/tests/media
[469/483] Linking target plugins/provider/tests/srtp
[470/483] Linking target plugins/provider/tests/sdp-crypto
[471/483] Linking target tests/emergency-call-types
[472/483] Linking target tests/util
[473/483] Linking target tests/manager
[474/483] Linking target tests/services/calls-dbus-server
[475/483] Linking target tests/plugins
[476/483] Linking target tests/ui-call
[477/483] Linking target tests/settings
[478/483] Linking target tests/contacts
[479/483] Linking target tests/dbus
[480/483] Linking target tests/ringer
[481/483] Generating doc/man-gnome-calls with a custom command (wrapped by meson to capture output)
[482/483] Linking target doc/libcalls-doc.so
[483/483] Linking target tests/application
buildPhase completed in 2 minutes 43 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
bwrap: setting up uid map: Permission denied</pre>

unblob
<pre>        finally:
            extractor.close()

        assert extractor.reports == []
        assert caught == []
&gt;       assert (tmp_path / &quot;extract&quot; / &quot;Vagrantfile&quot;).is_file()
E       AssertionError: assert False
E        +  where False = is_file()
E        +    where is_file = ((PosixPath(&#x27;/build/pytest-of-nixbld/pytest-0/test_extractall_ignores_gnu_ti0&#x27;) / &#x27;extract&#x27;) / &#x27;Vagrantfile&#x27;).is_file

tests/handlers/archive/test_tar.py:405: AssertionError
=============================== warnings summary ===============================
tests/test_handlers.py: 1364 warnings
  /nix/store/smwd56pl54f0pcjdspgh5vnf20c8xwsc-python3-3.13.13/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=1511) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/handlers/archive/test_tar.py::test_extractall_ignores_gnu_timestamp_prefix - AssertionError: assert False
= 1 failed, 1039 passed, 1 skipped, 4 deselected, 1364 warnings in 269.48s (0:04:29) =</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 5 packages built:

- ntfs3g (ntfsprogs)
- ntfs3g.dev (ntfsprogs.dev)
- ntfs3g.doc (ntfsprogs.doc)
- ntfs3g.man (ntfsprogs.man)
- wimlib
