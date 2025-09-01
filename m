From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exiv2: 0.28.5 -> 0.28.7
Date: Mon, 01 Sep 2025 07:12:54 +0000
Message-ID: <438993.c3241129346@nixpkgs.nixlore.dev>
In-Reply-To: <438993@nixpkgs.nixlore.dev>
References: <438993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438993#issuecomment-3241129346
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 438993`
Commit: `0960d502488e1f988a5641e455ce5390fae4cba7`

---
### `x86_64-linux`

  :fast_forward: 10 packages marked as broken and skipped:

- gimp3Plugins.bimp
- gimp3Plugins.exposureBlend
- gimp3Plugins.farbfeld
- gimp3Plugins.fourier
- gimp3Plugins.gimplensfun
- gimp3Plugins.lqrPlugin
- gimp3Plugins.resynthesizer
- gimp3Plugins.texturize
- gimp3Plugins.waveletSharpen
- gimpPlugins.exposureBlend

  :x: 3 packages failed to build:

- kgeotag
- pdf2djvu
- xpano

  :white_check_mark: 293 packages built:

- ansel
- art
- budgie-control-center
- budgie-control-center.debug
- bulk_extractor
- cheese
- cheese.devdoc
- cheese.man
- cinnamon-gsettings-overrides
- code-nautilus
- collision
- darktable
- digikam
- doodle
- dropbox-cli
- dropbox-cli.nautilusExtension
- eiciel
- eiciel.nautilusExtension
- entangle
- exiv2
- exiv2.dev
- exiv2.doc
- exiv2.lib
- exiv2.man
- file-roller
- geeqie
- gegl
- gegl.dev
- gegl.devdoc
- gexiv2
- gexiv2.dev
- gexiv2.devdoc
- gimp
- gimp-with-plugins
- gimp.dev
- gimp3
- gimp3-with-plugins
- gimp3.dev
- gimp3.devdoc
- gimp3Plugins.gmic
- gimp3Plugins.lightning
- gimpPlugins.bimp
- gimpPlugins.farbfeld
- gimpPlugins.fourier
- gimpPlugins.gimplensfun
- gimpPlugins.gmic
- gimpPlugins.lightning
- gimpPlugins.lqrPlugin
- gimpPlugins.resynthesizer
- gimpPlugins.texturize
- gimpPlugins.waveletSharpen
- gnome-color-manager
- gnome-commander
- gnome-control-center
- gnome-control-center.debug
- gnome-music
- gnome-photos
- gnome-photos.installedTests
- gnome-terminal
- gnomeExtensions.gtk4-desktop-icons-ng-ding
- gnunet
- gnunet-gtk
- gnunet-messenger-cli
- gpscorrelate
- gramps
- gramps.dist
- grilo-plugins
- gthumb
- haruna
- hdrmerge
- hugin
- insync-nautilus
- kdePackages.arianna
- kdePackages.arianna.debug
- kdePackages.arianna.dev
- kdePackages.arianna.devtools
- kdePackages.ark
- kdePackages.ark.debug
- kdePackages.ark.dev
- kdePackages.ark.devtools
- kdePackages.baloo
- kdePackages.baloo-widgets
- kdePackages.baloo-widgets.debug
- kdePackages.baloo-widgets.dev
- kdePackages.baloo-widgets.devtools
- kdePackages.baloo.debug
- kdePackages.baloo.dev
- kdePackages.baloo.devtools
- kdePackages.calligra
- kdePackages.calligra.debug
- kdePackages.calligra.dev
- kdePackages.calligra.devtools
- kdePackages.dolphin
- kdePackages.dolphin-plugins
- kdePackages.dolphin-plugins.debug
- kdePackages.dolphin-plugins.dev
- kdePackages.dolphin-plugins.devtools
- kdePackages.dolphin.debug
- kdePackages.dolphin.dev
- kdePackages.dolphin.devtools
- kdePackages.elisa
- kdePackages.elisa.debug
- kdePackages.elisa.dev
- kdePackages.elisa.devtools
- kdePackages.gwenview
- kdePackages.gwenview.debug
- kdePackages.gwenview.dev
- kdePackages.gwenview.devtools
- kdePackages.k3b
- kdePackages.k3b.debug
- kdePackages.k3b.dev
- kdePackages.k3b.devtools
- kdePackages.kdegraphics-thumbnailers
- kdePackages.kdegraphics-thumbnailers.debug
- kdePackages.kdegraphics-thumbnailers.dev
- kdePackages.kdegraphics-thumbnailers.devtools
- kdePackages.kdenlive
- kdePackages.kdenlive.debug
- kdePackages.kdenlive.dev
- kdePackages.kdenlive.devtools
- kdePackages.kdeplasma-addons
- kdePackages.kdeplasma-addons.debug
- kdePackages.kdeplasma-addons.dev
- kdePackages.kdeplasma-addons.devtools
- kdePackages.kfilemetadata
- kdePackages.kfilemetadata.debug
- kdePackages.kfilemetadata.dev
- kdePackages.kfilemetadata.devtools
- kdePackages.kfind
- kdePackages.kfind.debug
- kdePackages.kfind.dev
- kdePackages.kfind.devtools
- kdePackages.khelpcenter
- kdePackages.khelpcenter.debug
- kdePackages.khelpcenter.dev
- kdePackages.khelpcenter.devtools
- kdePackages.kio-extras
- kdePackages.kio-extras.debug
- kdePackages.kio-extras.dev
- kdePackages.kio-extras.devtools
- kdePackages.kio-fuse
- kdePackages.kio-fuse.debug
- kdePackages.kio-fuse.dev
- kdePackages.kio-fuse.devtools
- kdePackages.koi
- kdePackages.koko
- kdePackages.koko.debug
- kdePackages.koko.dev
- kdePackages.koko.devtools
- kdePackages.kwin-x11
- kdePackages.kwin-x11.debug
- kdePackages.kwin-x11.dev
- kdePackages.kwin-x11.devtools
- kdePackages.libkexiv2
- kdePackages.libkexiv2.debug
- kdePackages.libkexiv2.dev
- kdePackages.libkexiv2.devtools
- kdePackages.okular
- kdePackages.okular.debug
- kdePackages.okular.dev
- kdePackages.okular.devtools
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
- kile
- kphotoalbum
- krename
- krita
- krita-plugin-gmic
- libextractor
- libgnunetchat
- libsForQt5.baloo
- libsForQt5.baloo.dev
- libsForQt5.kfilemetadata
- libsForQt5.kfilemetadata.bin
- libsForQt5.kfilemetadata.dev
- localsearch
- lomiri.lomiri-camera-app
- lomiri.lomiri-filemanager-app
- lomiri.lomiri-gallery-app
- lomiri.lomiri-terminal-app
- lomiri.lomiri-ui-extras
- mediagoblin
- mediagoblin.dist
- mythtv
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
- nomacs
- nomacs-qt6
- nomacs-qt6.man
- nomacs.man
- nordic
- nordic.sddm
- nufraw
- nufraw-thumbnailer
- pantheon.elementary-greeter
- pantheon.elementary-onboarding
- pantheon.elementary-photos
- pantheon.elementary-settings-daemon
- pantheon.file-roller-contract
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-keyboard
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.switchboard-plug-security-privacy
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-quick-settings
- pantheon.wingpanel-with-indicators
- papers
- papers.dev
- papers.devdoc
- phosh
- phosh-mobile-settings
- photini
- photini.dist
- photoprism
- photoqt
- phototonic
- pineapple-pictures
- pix
- plasma-panel-colorizer
- plasma-panel-spacer-extended
- previewqt
- python312Packages.exiv2
- python312Packages.exiv2.dist
- python312Packages.py3exiv2
- python312Packages.py3exiv2.dist
- python313Packages.exiv2
- python313Packages.exiv2.dist
- python313Packages.py3exiv2
- python313Packages.py3exiv2.dist
- qgis
- qgis-ltr
- qimgv
- rapid-photo-downloader
- rapid-photo-downloader.dist
- rawtherapee
- shotwell
- siril
- stellarium
- taler-challenger
- taler-exchange
- taler-mdb
- taler-merchant
- taler-sync
- taler-twister
- tellico
- themechanger
- toppler
- totem
- tuba
- utterly-nord-plasma
- variety
- variety.dist
- vdrPlugins.xineliboutput
- viewnior
- viking
- vimiv-qt
- vimiv-qt.dist
- vkdt

---

Error logs: `x86_64-linux`

kgeotag
<pre>  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and references files it does not
  provide.

-- Generating done (0.4s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_C_COMPILER
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025
    PROTOC_EXE
    Protobuf_PROTOC_EXE
    Protobuf_PROTOC_EXECUTABLE

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>

pdf2djvu
<pre>$ cp /nix/store/aqhvq5j730ykj0ayw1r7l6yl13zz0skr-libtool-2.5.4/share/libtool/build-aux/config.sub tools/
$ rm -f tools/config.guess
$ cp /nix/store/aqhvq5j730ykj0ayw1r7l6yl13zz0skr-libtool-2.5.4/share/libtool/build-aux/config.guess tools/
$ rm -f tools/config.rpath
$ '[' -d /usr/local/share/gettext ]
$ '[' -d /nix/store/kyhz6yr96zgkw4y5nqyaxy7ghh37v87s-gettext-0.25.1/share/gettext ]
$ break
$ cp /nix/store/kyhz6yr96zgkw4y5nqyaxy7ghh37v87s-gettext-0.25.1/share/gettext/config.rpath tools/
$ mkdir -p m4
$ aclocal -I m4 --install
configure.ac:186: warning: macro 'AM_GNU_GETTEXT' not found in library
configure.ac:187: warning: macro 'AM_GNU_GETTEXT_VERSION' not found in library
configure.ac:188: warning: macro 'AM_ICONV' not found in library
aclocal: installing 'm4/pkg.m4' from '/nix/store/kpm72cx1jysgxw485i2gj2dwwqrisxdk-pkg-config-wrapper-0.29.2/share/aclocal/pkg.m4'
$ autoconf
configure.ac:186: error: possibly undefined macro: AM_GNU_GETTEXT
      If this token and others are legitimate, please use m4_pattern_allow.
      See the Autoconf documentation.
configure.ac:187: error: possibly undefined macro: AM_GNU_GETTEXT_VERSION
configure.ac:188: error: possibly undefined macro: AM_ICONV</pre>

xpano
<pre>  false

===============================================================================
test cases: 1 | 1 failed
assertions: 5 | 4 passed | 1 failed

75/76 Test #20: Stitcher pipeline defaults .......................   Passed   48.01 sec
76/76 Test #38: Stitcher pipeline OpenCV blender .................   Passed   29.26 sec

99% tests passed, 1 tests failed out of 76

Total Test time (real) =  53.73 sec

The following tests FAILED:
	 39 - Stitcher pipeline polling (Failed)
Errors while running CTest
FAILED: [code=8] CMakeFiles/test.util
cd /build/source/build && /nix/store/0vnarm4qjnj16dr3zj9kwq6bn79c0icn-cmake-3.31.7/bin/ctest --force-new-ctest-process
ninja: build stopped: subcommand failed.</pre>
