From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] treewide: almost-drop KF5
Date: Fri, 01 May 2026 17:55:02 +0000
Message-ID: <513691.c4360776911@nixpkgs.nixlore.dev>
In-Reply-To: <513691@nixpkgs.nixlore.dev>
References: <513691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513691#issuecomment-4360776911
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 513691`
Commit: `f25aec1d1644174202916228c0d8a46051f9ef30`

---
### `x86_64-linux`

  :fast_forward: 8 packages marked as broken and skipped:

- kdePackages.itinerary
- kdePackages.itinerary.debug
- kdePackages.itinerary.dev
- kdePackages.itinerary.devtools
- kdePackages.neochat
- kdePackages.neochat.debug
- kdePackages.neochat.dev
- kdePackages.neochat.devtools

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 5 packages failed to build:

- minitube
- obs-studio-plugins.distroav
- osmscout-server
- pure-maps
- qelectrotech

  :white_check_mark: 326 packages built:

- _86box
- _86box-with-roms
- amarok
- amarok.doc
- antimicrox
- basalt-monado
- beauty-line-icon-theme
- bitwig-studio (bitwig-studio6)
- bitwig-studio5
- bitwig-studio5-unwrapped
- calligraplan
- canta-theme
- cask-server
- clash-verge-rev
- clerk
- crow-translate
- darkly
- digikam
- drawpile
- drawpile-server-headless
- easyeffects
- easyeffects.debug
- espanso
- espanso-wayland
- fcitx5
- fcitx5-anthy
- fcitx5-array
- fcitx5-bamboo
- fcitx5-chewing
- fcitx5-gtk
- fcitx5-gtk.dev
- fcitx5-hangul
- fcitx5-lua
- fcitx5-m17n
- fcitx5-mcbopomofo
- fcitx5-mozc
- fcitx5-mozc-ut
- fcitx5-openbangla-keyboard
- fcitx5-rime
- fcitx5-skk
- fcitx5-table-extra
- fcitx5-table-other
- flat-remix-icon-theme
- gitbutler
- gnomeExtensions.easyeffects-preset-selector
- gruvbox-dark-icons-gtk
- haruna
- i3-layout-manager
- icemon
- kaidan
- kara
- kde-rounded-corners
- kdePackages.accessibility-inspector
- kdePackages.accessibility-inspector.debug
- kdePackages.accessibility-inspector.dev
- kdePackages.accessibility-inspector.devtools
- kdePackages.angelfish
- kdePackages.angelfish.debug
- kdePackages.angelfish.dev
- kdePackages.angelfish.devtools
- kdePackages.audiotube
- kdePackages.audiotube.debug
- kdePackages.audiotube.dev
- kdePackages.audiotube.devtools
- kdePackages.breeze
- kdePackages.breeze-gtk
- kdePackages.breeze-gtk.debug
- kdePackages.breeze-gtk.dev
- kdePackages.breeze-gtk.devtools
- kdePackages.breeze.debug
- kdePackages.breeze.dev
- kdePackages.breeze.qt5
- kdePackages.dynamic-workspaces
- kdePackages.fcitx5-chinese-addons (qt6Packages.fcitx5-chinese-addons)
- kdePackages.fcitx5-configtool (qt6Packages.fcitx5-configtool)
- kdePackages.fcitx5-qt (qt6Packages.fcitx5-qt)
- kdePackages.fcitx5-skk-qt (qt6Packages.fcitx5-skk-qt)
- kdePackages.fcitx5-unikey (qt6Packages.fcitx5-unikey)
- kdePackages.fcitx5-with-addons (qt6Packages.fcitx5-with-addons)
- kdePackages.futuresql (qt6Packages.futuresql)
- kdePackages.karousel
- kdePackages.kdeplasma-addons
- kdePackages.kdeplasma-addons.debug
- kdePackages.kdeplasma-addons.dev
- kdePackages.kdeplasma-addons.devtools
- kdePackages.kinfocenter
- kdePackages.kinfocenter.debug
- kdePackages.kinfocenter.dev
- kdePackages.kinfocenter.devtools
- kdePackages.kio-extras-kf5
- kdePackages.kmag
- kdePackages.kmag.debug
- kdePackages.kmag.dev
- kdePackages.kmag.devtools
- kdePackages.koi
- kdePackages.koko
- kdePackages.koko.debug
- kdePackages.koko.dev
- kdePackages.koko.devtools
- kdePackages.kontrast
- kdePackages.kontrast.debug
- kdePackages.kontrast.dev
- kdePackages.kontrast.devtools
- kdePackages.kquickimageedit (kdePackages.kquickimageeditor, qt6Packages.kquickimageedit)
- kdePackages.krohnkite
- kdePackages.kwayland-integration
- kdePackages.kwin
- kdePackages.kwin-x11
- kdePackages.kwin-x11.debug
- kdePackages.kwin-x11.dev
- kdePackages.kwin-x11.devtools
- kdePackages.kwin.debug
- kdePackages.kwin.dev
- kdePackages.kwin.devtools
- kdePackages.kzones
- kdePackages.libqaccessibilityclient (qt6Packages.libqaccessibilityclient)
- kdePackages.libqaccessibilityclient.dev (qt6Packages.libqaccessibilityclient.dev)
- kdePackages.oxygen
- kdePackages.oxygen.debug
- kdePackages.oxygen.dev
- kdePackages.oxygen.qt5
- kdePackages.plasma-browser-integration
- kdePackages.plasma-browser-integration.debug
- kdePackages.plasma-browser-integration.dev
- kdePackages.plasma-browser-integration.devtools
- kdePackages.plasma-desktop
- kdePackages.plasma-desktop.debug
- kdePackages.plasma-desktop.dev
- kdePackages.plasma-desktop.devtools
- kdePackages.plasma-integration
- kdePackages.plasma-integration.debug
- kdePackages.plasma-integration.dev
- kdePackages.plasma-integration.qt5
- kdePackages.plasma-login-manager
- kdePackages.plasma-login-manager.debug
- kdePackages.plasma-login-manager.dev
- kdePackages.plasma-login-manager.devtools
- kdePackages.plasma-mobile
- kdePackages.plasma-mobile.debug
- kdePackages.plasma-mobile.dev
- kdePackages.plasma-mobile.devtools
- kdePackages.plasma-pa
- kdePackages.plasma-pa.debug
- kdePackages.plasma-pa.dev
- kdePackages.plasma-pa.devtools
- kdePackages.plasma-setup
- kdePackages.plasma-setup.debug
- kdePackages.plasma-setup.dev
- kdePackages.plasma-setup.devtools
- kdePackages.plasma-welcome
- kdePackages.plasma-welcome.debug
- kdePackages.plasma-welcome.dev
- kdePackages.plasma-welcome.devtools
- kdePackages.plasma-workspace
- kdePackages.plasma-workspace.debug
- kdePackages.plasma-workspace.dev
- kdePackages.plasma-workspace.devtools
- kdePackages.plasma-workspace.sessions
- kdePackages.powerdevil
- kdePackages.powerdevil.debug
- kdePackages.powerdevil.dev
- kdePackages.powerdevil.devtools
- kdePackages.sierra-breeze-enhanced (qt6Packages.sierra-breeze-enhanced)
- kdePackages.skanpage
- kdePackages.skanpage.debug
- kdePackages.skanpage.dev
- kdePackages.skanpage.devtools
- kdePackages.spacebar
- kdePackages.spacebar.debug
- kdePackages.spacebar.dev
- kdePackages.spacebar.devtools
- kdePackages.spectacle
- kdePackages.spectacle.debug
- kdePackages.spectacle.dev
- kdePackages.spectacle.devtools
- kdePackages.xdg-desktop-portal-kde
- kdePackages.xdg-desktop-portal-kde.debug
- kdePackages.xdg-desktop-portal-kde.dev
- kdePackages.xdg-desktop-portal-kde.devtools
- kdiff3
- kime
- kotatogram-desktop
- kphotoalbum
- krename
- kronometer
- krusader
- ksnip
- la-capitaine-icon-theme
- labplot
- libime
- libsForQt5.fcitx5-qt
- licensedigger
- lomiri.lomiri
- lomiri.lomiri-calendar-app
- lomiri.lomiri-indicator-datetime
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-system-settings-unwrapped.dev
- melonds
- mkcal
- mkcal.dev
- mkcal.doc
- mlterm
- mlterm-wayland
- modrinth-app
- modrinth-app-unwrapped
- muse
- nextcloud-client
- nextcloud-client.dev
- nordic
- nordic.sddm
- numix-icon-theme
- numix-icon-theme-circle
- numix-icon-theme-square
- obs-studio
- obs-studio-plugins.advanced-scene-switcher
- obs-studio-plugins.droidcam-obs
- obs-studio-plugins.input-overlay
- obs-studio-plugins.looking-glass-obs
- obs-studio-plugins.obs-3d-effect
- obs-studio-plugins.obs-advanced-masks
- obs-studio-plugins.obs-aitum-multistream
- obs-studio-plugins.obs-backgroundremoval
- obs-studio-plugins.obs-browser-transition
- obs-studio-plugins.obs-color-monitor
- obs-studio-plugins.obs-command-source
- obs-studio-plugins.obs-composite-blur
- obs-studio-plugins.obs-dir-watch-media
- obs-studio-plugins.obs-dvd-screensaver
- obs-studio-plugins.obs-freeze-filter
- obs-studio-plugins.obs-gradient-source
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-hyperion
- obs-studio-plugins.obs-livesplit-one
- obs-studio-plugins.obs-markdown
- obs-studio-plugins.obs-media-controls
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.obs-mute-filter
- obs-studio-plugins.obs-noise
- obs-studio-plugins.obs-pipewire-audio-capture
- obs-studio-plugins.obs-plugin-countdown
- obs-studio-plugins.obs-recursion-effect
- obs-studio-plugins.obs-replay-source
- obs-studio-plugins.obs-retro-effects
- obs-studio-plugins.obs-rgb-levels
- obs-studio-plugins.obs-scale-to-sound
- obs-studio-plugins.obs-scene-as-transition
- obs-studio-plugins.obs-shaderfilter
- obs-studio-plugins.obs-source-clone
- obs-studio-plugins.obs-source-record
- obs-studio-plugins.obs-source-switcher
- obs-studio-plugins.obs-stroke-glow-shadow
- obs-studio-plugins.obs-teleport
- obs-studio-plugins.obs-text-pthread
- obs-studio-plugins.obs-transition-table
- obs-studio-plugins.obs-tuna
- obs-studio-plugins.obs-vaapi
- obs-studio-plugins.obs-vertical-canvas
- obs-studio-plugins.obs-vintage-filter
- obs-studio-plugins.obs-vkcapture
- obs-studio-plugins.obs-vnc
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.pixel-art
- obs-studio-plugins.waveform
- obs-studio-plugins.wlrobs
- obs-studio.debug
- okteta
- okteta.dev
- one-click-backup
- oranchelo-icon-theme
- pa-notify
- papirus-maia-icon-theme
- pcsx2
- perses
- perses.cue
- photoqt
- pinentry-rofi
- plasma-hud
- plasma-panel-colorizer
- plasma-panel-spacer-extended
- previewqt
- prismlauncher
- prismlauncher-unwrapped
- qstopmotion
- qtengine
- qtorganizer-mkcal
- quassel
- quasselClient
- quasselDaemon
- reversal-icon-theme
- rofi
- rofi-blezz
- rofi-calc
- rofi-emoji
- rofi-file-browser
- rofi-games
- rofi-menugen
- rofi-pass
- rofi-pass-wayland
- rofi-pulse-select
- rofi-screenshot
- rofi-systemd
- rofi-top
- rofi-unwrapped
- rofi-vpn
- rsibreak
- ruqola
- sfxr-qt
- subtitlecomposer
- tail-tray
- tela-circle-icon-theme
- tela-icon-theme
- todofi-sh
- turbo
- turbo-unwrapped
- ueberzugpp
- utterly-nord-plasma
- wl-mirror
- wlay
- x2goclient
- xcb-imdkit
- ytfzf
- zafiro-icons
- zeal

---

Error logs: `x86_64-linux`

minitube
<pre>                 from /nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/include/QtGui/qpointingdevice.h:9,
                 from /nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/include/QtGui/qeventpoint.h:9,
                 from /nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/include/QtGui/qevent.h:20,
                 from /nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/include/QtGui/qtextlayout.h:7,
                 from /nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/include/QtGui/qabstracttextdocumentlayout.h:9,
                 from /nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/include/QtGui/QtGui:6,
                 from /nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/include/QtWidgets/QtWidgetsDepends:4,
                 from /nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/include/QtWidgets/QtWidgets:3,
                 from src/downloadmanager.h:24,
                 from src/downloadmanager.cpp:21:
/nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/include/QtGui/qguiapplication.h:161:89: note: declared here
  161 |     QT_DEPRECATED_VERSION_X_6_0(&quot;Handle QEvent::ApplicationPaletteChange instead&quot;) void paletteChanged(const QPalette &amp;pal);
      |                                                                                         ^~~~~~~~~~~~~~
lib/qt-reusable-widgets/iconutils.h: In static member function &#x27;static void IconUtils::setIcon(T*, const char*)&#x27;:
lib/qt-reusable-widgets/iconutils.h:23:46: warning: &#x27;void QGuiApplication::paletteChanged(const QPalette&amp;)&#x27; is deprecated: Handle QEvent::ApplicationPaletteChange instead [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
   23 |         obj-&gt;connect(qApp, &amp;QGuiApplication::paletteChanged, obj, setObjIcon);
      |                                              ^~~~~~~~~~~~~~
/nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/include/QtGui/qguiapplication.h:161:89: note: declared here
  161 |     QT_DEPRECATED_VERSION_X_6_0(&quot;Handle QEvent::ApplicationPaletteChange instead&quot;) void paletteChanged(const QPalette &amp;pal);
      |                                                                                         ^~~~~~~~~~~~~~</pre>

osmscout-server
<pre>                 from /nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtCore/QtCore:70,
                 from /nix/store/grxzklfgdzn4s83rxn9s0dyd547gpxf0-qtdeclarative-5.15.18-dev/include/QtQuick/QtQuickDepends:3,
                 from /nix/store/grxzklfgdzn4s83rxn9s0dyd547gpxf0-qtdeclarative-5.15.18-dev/include/QtQuick/QtQuick:3,
                 from src/main.cpp:17:
/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtCore/qfileinfo.h:139:15: note: declared here
  139 |     QDateTime created() const;
      |               ^~~~~~~
In file included from src/fileselector/filemodel.h:36,
                 from moc_filemodel.cpp:10:
src/fileselector/statfileinfo.h: In member function &#x27;QDateTime StatFileInfo::created() const&#x27;:
src/fileselector/statfileinfo.h:101:58: warning: &#x27;QDateTime QFileInfo::created() const&#x27; is deprecated: Use either birthTime() or metadataChangeTime() [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  101 |     QDateTime created() const { return m_fileInfo.created(); }
      |                                        ~~~~~~~~~~~~~~~~~~^~
In file included from /nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtCore/QFileInfo:1,
                 from src/fileselector/statfileinfo.h:36:
/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtCore/qfileinfo.h:139:15: note: declared here
  139 |     QDateTime created() const;
      |               ^~~~~~~
g++ -Wl,-O1 -Wl,-rpath,/nix/store/kpxacbg686zhc53w69wbjhsr07lvcdfi-qtbase-5.15.18/lib -Wl,-rpath-link,/nix/store/7anslfrg3vj73mgxvhl6nb0dgzflx1dv-qtquickcontrols2-5.15.18/lib -Wl,-rpath-link,/nix/store/3py4jwxhj55j2d4lbq6sfc1634pqaply-qtdeclarative-5.15.18/lib -Wl,-rpath-link,/nix/store/kpxacbg686zhc53w69wbjhsr07lvcdfi-qtbase-5.15.18/lib -o osmscout-server-gui src/geomaster.o src/infohub.o src/logger.o src/main.o src/appsettings.o src/mapmanager.o src/modulechecker.o src/servercontroller.o src/serverdbusroot.o src/systemdservice.o src/trackdbusservice.o src/fileselector/filemodel.o src/fileselector/statfileinfo.o qrc_qml_main.o qrc_icons.o qrc_qml_qtcontrols.o qrc_qmake_qmake_qm_files.o moc_appsettings.o moc_geomaster.o moc_infohub.o moc_logger.o moc_mapmanager.o moc_modulechecker.o moc_servercontroller.o moc_serverdbusroot.o moc_systemdservice.o moc_trackdbusservice.o moc_filemodel.o   -L/nix/store/fdqacryg2w9kiwb94c9rzfsyff4im8xj-libglvnd-1.7.0/lib /nix/store/7anslfrg3vj73mgxvhl6nb0dgzflx1dv-qtquickcontrols2-5.15.18/lib/libQt5QuickControls2.so /nix/store/3py4jwxhj55j2d4lbq6sfc1634pqaply-qtdeclarative-5.15.18/lib/libQt5Quick.so /nix/store/kpxacbg686zhc53w69wbjhsr07lvcdfi-qtbase-5.15.18/lib/libQt5Widgets.so /nix/store/kpxacbg686zhc53w69wbjhsr07lvcdfi-qtbase-5.15.18/lib/libQt5Gui.so /nix/store/3py4jwxhj55j2d4lbq6sfc1634pqaply-qtdeclarative-5.15.18/lib/libQt5QmlModels.so /nix/store/3py4jwxhj55j2d4lbq6sfc1634pqaply-qtdeclarative-5.15.18/lib/libQt5Qml.so /nix/store/kpxacbg686zhc53w69wbjhsr07lvcdfi-qtbase-5.15.18/lib/libQt5Network.so /nix/store/kpxacbg686zhc53w69wbjhsr07lvcdfi-qtbase-5.15.18/lib/libQt5DBus.so /nix/store/kpxacbg686zhc53w69wbjhsr07lvcdfi-qtbase-5.15.18/lib/libQt5Core.so -lGL -pthread
make[1]: Leaving directory &#x27;/build/source/gui&#x27;</pre>

qelectrotech
<pre>[ 78%] Building CXX object CMakeFiles/qelectrotech.dir/sources/TerminalStrip/terminalstripdata.cpp.o
[ 78%] Building CXX object CMakeFiles/qelectrotech.dir/sources/TerminalStrip/ui/addterminalstripitemdialog.cpp.o
[ 79%] Building CXX object CMakeFiles/qelectrotech.dir/sources/TerminalStrip/ui/freeterminaleditor.cpp.o
[ 79%] Building CXX object CMakeFiles/qelectrotech.dir/sources/TerminalStrip/ui/freeterminalmodel.cpp.o
[ 79%] Building CXX object CMakeFiles/qelectrotech.dir/sources/TerminalStrip/ui/terminalstripcreatordialog.cpp.o
[ 80%] Building CXX object CMakeFiles/qelectrotech.dir/sources/TerminalStrip/ui/terminalstripeditor.cpp.o
[ 80%] Building CXX object CMakeFiles/qelectrotech.dir/sources/TerminalStrip/ui/terminalstripeditorwindow.cpp.o
[ 80%] Building CXX object CMakeFiles/qelectrotech.dir/sources/TerminalStrip/ui/terminalstriplayouteditor.cpp.o
[ 80%] Building CXX object CMakeFiles/qelectrotech.dir/sources/TerminalStrip/ui/terminalstripmodel.cpp.o
[ 81%] Building CXX object CMakeFiles/qelectrotech.dir/sources/TerminalStrip/ui/terminalstriptreedockwidget.cpp.o
[ 81%] Building CXX object CMakeFiles/qelectrotech.dir/sources/TerminalStrip/ui/ConfigPage/terminalstripprojectconfigpage.cpp.o
In file included from /build/source/sources/TerminalStrip/ui/terminalstripeditor.cpp:19:
/build/source/build/qelectrotech_autogen/include/ui_terminalstripeditor.h:29:10: fatal error: kcolorcombo.h: No such file or directory
   29 | #include &quot;kcolorcombo.h&quot;
      |          ^~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/qelectrotech.dir/build.make:24727: CMakeFiles/qelectrotech.dir/sources/TerminalStrip/ui/terminalstripeditor.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:115: CMakeFiles/qelectrotech.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
