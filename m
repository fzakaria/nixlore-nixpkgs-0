From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpkg: 1.23.5 -> 1.23.6
Date: Mon, 09 Mar 2026 09:08:24 +0000
Message-ID: <498019.c4022241633@nixpkgs.nixlore.dev>
In-Reply-To: <498019@nixpkgs.nixlore.dev>
References: <498019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498019#issuecomment-4022241633
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 498019`
Commit: `e1c1d7f0adaf3f981eee4c56a9e8ea3351553028`

---
### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- beekeeper-studio
- deltatouch
- lomiri.morph-browser
- lomiri.morph-browser.doc

  :x: 48 packages failed to build:

- ayatana-indicator-bluetooth
- ayatana-indicator-datetime
- ayatana-indicator-display
- ayatana-indicator-power
- ayatana-indicator-session
- ayatana-indicator-sound
- blackfire
- hqplayer-desktop
- hqplayer-desktop.doc
- libayatana-common
- lomiri.lomiri
- lomiri.lomiri-calculator-app
- lomiri.lomiri-calendar-app
- lomiri.lomiri-camera-app
- lomiri.lomiri-clock-app
- lomiri.lomiri-content-hub
- lomiri.lomiri-content-hub.dev
- lomiri.lomiri-content-hub.doc
- lomiri.lomiri-content-hub.examples
- lomiri.lomiri-docviewer-app
- lomiri.lomiri-filemanager-app
- lomiri.lomiri-gallery-app
- lomiri.lomiri-indicator-datetime
- lomiri.lomiri-indicator-network
- lomiri.lomiri-indicator-network.dev
- lomiri.lomiri-indicator-network.doc
- lomiri.lomiri-mediaplayer-app
- lomiri.lomiri-music-app
- lomiri.lomiri-push-qml
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-system-settings-unwrapped.dev
- lomiri.lomiri-telephony-service
- lomiri.lomiri-terminal-app
- lomiri.lomiri-ui-extras
- lomiri.lomiri-ui-toolkit
- lomiri.lomiri-ui-toolkit.dev
- lomiri.lomiri-ui-toolkit.doc
- lomiri.lomiri-url-dispatcher
- lomiri.lomiri-url-dispatcher.dev
- lomiri.lomiri-url-dispatcher.lib
- lomiri.qtmir
- lomiri.qtmir.dev
- lomiri.teleports
- pike
- silverfort-client
- tests.auto-patchelf-structured-log

  :white_check_mark: 179 packages built:

- airtame
- apkg
- apkg.dist
- appgate-sdp
- apt
- apt.dev
- apt.doc
- apt.man
- bdf2psf
- bilibili
- bisq2
- bitcomet
- brave
- cargo-deb
- cloudflare-warp
- cozette
- dcp375cw-cupswrapper
- dcp9020cdw-cupswrapper
- debian-devscripts
- debootstrap
- debos
- distrobuilder
- dpkg
- feishu
- fflinuxprint
- git-buildpackage
- git-buildpackage.dist
- gohufont
- greenfoot
- guymager
- hydra
- hydra.doc
- jibri
- jicofo
- jigasi
- jitsi-meet-prosody
- jitsi-videobridge
- kodelife
- koreader
- lomiri.libusermetrics
- lomiri.libusermetrics.dev
- lomiri.libusermetrics.doc
- lomiri.lomiri-app-launch
- lomiri.lomiri-app-launch.dev
- lomiri.lomiri-app-launch.doc
- lunacy
- m32edit
- marvin
- mlxbf-bootimages
- molly-guard
- mullvad-vpn
- networkaudiod
- odoo
- odoo.dist
- odoo18
- odoo18.dist
- parsec-bin
- pdfstudio2021
- pdfstudio2022
- pdfstudio2023
- pdfstudio2024
- pdfstudioviewer
- pdftowrite
- pdftowrite.dist
- perlPackages.pacup (perl5Packages.pacup)
- plex
- plexRaw
- plexRaw.basedb
- polar-bookshelf
- polar-bookshelf1
- positron-bin
- python313Packages.python-apt
- python313Packages.python-apt.dist
- python314Packages.python-apt
- python314Packages.python-apt.dist
- qq
- spotube
- sslmate-agent
- standardnotes
- tableplus
- tana
- tests.hardeningFlags-clang.allExplicitDisabledBindNow
- tests.hardeningFlags-clang.allExplicitDisabledFortify
- tests.hardeningFlags-clang.allExplicitDisabledStackProtector
- tests.hardeningFlags-clang.bindNowExplicitDisabled
- tests.hardeningFlags-clang.bindNowExplicitEnabled
- tests.hardeningFlags-clang.fortify1ExplicitDisabledCmdlineEnabled
- tests.hardeningFlags-clang.fortify1ExplicitEnabledCmdlineDisabled
- tests.hardeningFlags-clang.fortify3EnabledEnvEnablesFortify1
- tests.hardeningFlags-clang.fortify3ExplicitDisabled
- tests.hardeningFlags-clang.fortify3ExplicitDisabledDoesntDisableFortify
- tests.hardeningFlags-clang.fortify3StdenvUnsupp
- tests.hardeningFlags-clang.fortify3StdenvUnsuppDoesntUnsuppFortify1
- tests.hardeningFlags-clang.fortifyEnabledEnvDoesntEnableFortify3
- tests.hardeningFlags-clang.fortifyExplicitDisabled
- tests.hardeningFlags-clang.fortifyExplicitDisabledDisablesFortify3
- tests.hardeningFlags-clang.fortifyExplicitEnabled
- tests.hardeningFlags-clang.fortifyStdenvUnsupp
- tests.hardeningFlags-clang.fortifyStdenvUnsuppUnsupportsFortify3
- tests.hardeningFlags-clang.pieAlwaysEnabled
- tests.hardeningFlags-clang.relROExplicitEnabled
- tests.hardeningFlags-clang.sfa1EnabledEnvDoesntEnableSfa3
- tests.hardeningFlags-clang.sfa1StdenvUnsupp
- tests.hardeningFlags-clang.sfa1StdenvUnsuppUnsupportsSfa3
- tests.hardeningFlags-clang.sfa1explicitDisabled
- tests.hardeningFlags-clang.sfa1explicitDisabledDisablesSfa3
- tests.hardeningFlags-clang.sfa1explicitEnabled
- tests.hardeningFlags-clang.sfa1explicitEnabledDoesntProtectDefLen1
- tests.hardeningFlags-clang.sfa3EnabledEnvEnablesSfa1
- tests.hardeningFlags-clang.sfa3StdenvUnsupp
- tests.hardeningFlags-clang.sfa3StdenvUnsuppDoesntUnsuppSfa1
- tests.hardeningFlags-clang.sfa3explicitDisabledDoesntDisableSfa1
- tests.hardeningFlags-clang.sfa3explicitEnabledDoesntProtectCorrectFlex
- tests.hardeningFlags-clang.sfa3explicitEnabledProtectsDefLen1
- tests.hardeningFlags-clang.stackProtectorExplicitDisabled
- tests.hardeningFlags-clang.stackProtectorExplicitEnabled
- tests.hardeningFlags-clang.stackProtectorRedisabledEnv
- tests.hardeningFlags-clang.stackProtectorReenabledEnv
- tests.hardeningFlags-clang.stackProtectorReenabledFromAllEnv
- tests.hardeningFlags-clang.stackProtectorStdenvUnsupp
- tests.hardeningFlags-clang.stackProtectorUnsupportedEnabledEnv
- tests.hardeningFlags.allExplicitDisabledBindNow (tests.hardeningFlags-gcc.allExplicitDisabledBindNow)
- tests.hardeningFlags.allExplicitDisabledFortify (tests.hardeningFlags-gcc.allExplicitDisabledFortify)
- tests.hardeningFlags.allExplicitDisabledStackProtector (tests.hardeningFlags-gcc.allExplicitDisabledStackProtector)
- tests.hardeningFlags.bindNowExplicitDisabled (tests.hardeningFlags-gcc.bindNowExplicitDisabled)
- tests.hardeningFlags.bindNowExplicitEnabled (tests.hardeningFlags-gcc.bindNowExplicitEnabled)
- tests.hardeningFlags.fortify1ExplicitDisabledCmdlineEnabled (tests.hardeningFlags-gcc.fortify1ExplicitDisabledCmdlineEnabled)
- tests.hardeningFlags.fortify1ExplicitEnabledCmdlineDisabled (tests.hardeningFlags-gcc.fortify1ExplicitEnabledCmdlineDisabled)
- tests.hardeningFlags.fortify3EnabledEnvEnablesFortify1 (tests.hardeningFlags-gcc.fortify3EnabledEnvEnablesFortify1)
- tests.hardeningFlags.fortify3ExplicitDisabled (tests.hardeningFlags-gcc.fortify3ExplicitDisabled)
- tests.hardeningFlags.fortify3ExplicitDisabledDoesntDisableFortify (tests.hardeningFlags-gcc.fortify3ExplicitDisabledDoesntDisableFortify)
- tests.hardeningFlags.fortify3ExplicitEnabled (tests.hardeningFlags-gcc.fortify3ExplicitEnabled)
- tests.hardeningFlags.fortify3StdenvUnsupp (tests.hardeningFlags-gcc.fortify3StdenvUnsupp)
- tests.hardeningFlags.fortify3StdenvUnsuppDoesntUnsuppFortify1 (tests.hardeningFlags-gcc.fortify3StdenvUnsuppDoesntUnsuppFortify1)
- tests.hardeningFlags.fortifyEnabledEnvDoesntEnableFortify3 (tests.hardeningFlags-gcc.fortifyEnabledEnvDoesntEnableFortify3)
- tests.hardeningFlags.fortifyExplicitDisabled (tests.hardeningFlags-gcc.fortifyExplicitDisabled)
- tests.hardeningFlags.fortifyExplicitDisabledDisablesFortify3 (tests.hardeningFlags-gcc.fortifyExplicitDisabledDisablesFortify3)
- tests.hardeningFlags.fortifyExplicitEnabled (tests.hardeningFlags-gcc.fortifyExplicitEnabled)
- tests.hardeningFlags.fortifyStdenvUnsupp (tests.hardeningFlags-gcc.fortifyStdenvUnsupp)
- tests.hardeningFlags.fortifyStdenvUnsuppUnsupportsFortify3 (tests.hardeningFlags-gcc.fortifyStdenvUnsuppUnsupportsFortify3)
- tests.hardeningFlags.pieAlwaysEnabled (tests.hardeningFlags-gcc.pieAlwaysEnabled)
- tests.hardeningFlags.relROExplicitEnabled (tests.hardeningFlags-gcc.relROExplicitEnabled)
- tests.hardeningFlags.sfa1EnabledEnvDoesntEnableSfa3 (tests.hardeningFlags-gcc.sfa1EnabledEnvDoesntEnableSfa3)
- tests.hardeningFlags.sfa1StdenvUnsupp (tests.hardeningFlags-gcc.sfa1StdenvUnsupp)
- tests.hardeningFlags.sfa1StdenvUnsuppUnsupportsSfa3 (tests.hardeningFlags-gcc.sfa1StdenvUnsuppUnsupportsSfa3)
- tests.hardeningFlags.sfa1explicitDisabled (tests.hardeningFlags-gcc.sfa1explicitDisabled)
- tests.hardeningFlags.sfa1explicitDisabledDisablesSfa3 (tests.hardeningFlags-gcc.sfa1explicitDisabledDisablesSfa3)
- tests.hardeningFlags.sfa1explicitEnabled (tests.hardeningFlags-gcc.sfa1explicitEnabled)
- tests.hardeningFlags.sfa1explicitEnabledDoesntProtectDefLen1 (tests.hardeningFlags-gcc.sfa1explicitEnabledDoesntProtectDefLen1)
- tests.hardeningFlags.sfa3EnabledEnvEnablesSfa1 (tests.hardeningFlags-gcc.sfa3EnabledEnvEnablesSfa1)
- tests.hardeningFlags.sfa3StdenvUnsupp (tests.hardeningFlags-gcc.sfa3StdenvUnsupp)
- tests.hardeningFlags.sfa3StdenvUnsuppDoesntUnsuppSfa1 (tests.hardeningFlags-gcc.sfa3StdenvUnsuppDoesntUnsuppSfa1)
- tests.hardeningFlags.sfa3explicitDisabledDoesntDisableSfa1 (tests.hardeningFlags-gcc.sfa3explicitDisabledDoesntDisableSfa1)
- tests.hardeningFlags.sfa3explicitEnabledDoesntProtectCorrectFlex (tests.hardeningFlags-gcc.sfa3explicitEnabledDoesntProtectCorrectFlex)
- tests.hardeningFlags.sfa3explicitEnabledProtectsDefLen1 (tests.hardeningFlags-gcc.sfa3explicitEnabledProtectsDefLen1)
- tests.hardeningFlags.stackProtectorExplicitDisabled (tests.hardeningFlags-gcc.stackProtectorExplicitDisabled)
- tests.hardeningFlags.stackProtectorExplicitEnabled (tests.hardeningFlags-gcc.stackProtectorExplicitEnabled)
- tests.hardeningFlags.stackProtectorRedisabledEnv (tests.hardeningFlags-gcc.stackProtectorRedisabledEnv)
- tests.hardeningFlags.stackProtectorReenabledEnv (tests.hardeningFlags-gcc.stackProtectorReenabledEnv)
- tests.hardeningFlags.stackProtectorReenabledFromAllEnv (tests.hardeningFlags-gcc.stackProtectorReenabledFromAllEnv)
- tests.hardeningFlags.stackProtectorStdenvUnsupp (tests.hardeningFlags-gcc.stackProtectorStdenvUnsupp)
- tests.hardeningFlags.stackProtectorUnsupportedEnabledEnv (tests.hardeningFlags-gcc.stackProtectorUnsupportedEnabledEnv)
- ticktick
- touchosc
- typora
- ubports-click
- unifi
- unixODBCDrivers.msodbcsql17
- unixODBCDrivers.msodbcsql18
- unixODBCDrivers.redshift
- uw-ttyp0
- waveterm
- wechat-uos
- wemeet
- wkhtmltopdf
- x32edit
- xunlei-uos
- z-library-desktop
- zepp-simulator

---

Error logs: `aarch64-linux`

lomiri.lomiri-ui-toolkit
<pre>  inversemousearea
  performance
  qquick_image_extension
  recreateview
  touchregistry
  tst_label13.qml
  tst_listitem_focus_bug.13.qml
  tst_scrollbar.13.qml
  tst_shortcuts.13.qml
  tst_tabbar.11.qml
  tst_tabs_with_repeater.11.qml
  tst_tabs_with_repeater.DEPRECATED_TOOLBAR.11.qml
  tst_textinput_touch.SEGFAULT.11.qml

Woot! Known problematic tests passed!
Consider removing these from ERROR_EXCEPTIONS/EXCEPTIONS in tests/checkresults.sh!
  tst_slotslayout.13.qml

make check in virtual frame buffer failed...
Tail of xvfb-run output:</pre>

pike
<pre>./precompile.sh: line 135: /build/source/src/tpike: not found
precompile: /build/source/src/test-pike /build/source/bin/make_interpret_functions.pike /build/source/src/interpret_functions.h (method=QQQ)
./precompile.sh: line 135: /build/source/src/test-pike: not found
precompile: /build/source/src/pike -DNOT_INSTALLED -DPRECOMPILED_SEARCH_MORE -m/build/source/src/master.pike  /build/source/bin/make_interpret_functions.pike /build/source/src/interpret_functions.h (method=QQQQQ)
./precompile.sh: line 135: /build/source/src/pike: not found
precompile: /build/source/src/pike -DNOT_INSTALLED -DPRECOMPILED_SEARCH_MORE -m/build/source/src/master.pike  /build/source/bin/make_interpret_functions.pike /build/source/src/interpret_functions.h (method=QQQQQQ)
./precompile.sh: line 135: /build/source/src/pike: not found
precompile: /nix/store/pnp4a7hb46c2g6adblgssll43wiid8ck-pike-bootstrap-8.0.1956/bin/pike /build/source/bin/make_interpret_functions.pike /build/source/src/interpret_functions.h (method=QQQQQQ)
precompile: /build/source/src/pike -DNOT_INSTALLED -DPRECOMPILED_SEARCH_MORE -m/build/source/src/master.pike  /build/source/bin/make_interpret_functions.pike /build/source/src/interpret_functions.h (method=Q)
./precompile.sh: line 135: /build/source/src/pike: not found
precompile: /build/source/src/tpike -DNOT_INSTALLED -DPRECOMPILED_SEARCH_MORE -m/build/source/src/master.pike  /build/source/bin/make_interpret_functions.pike /build/source/src/interpret_functions.h (method=QQ)
./precompile.sh: line 135: /build/source/src/tpike: not found
precompile: /build/source/src/test-pike /build/source/bin/make_interpret_functions.pike /build/source/src/interpret_functions.h (method=QQQ)
./precompile.sh: line 135: /build/source/src/test-pike: not found
precompile: /build/source/src/pike -DNOT_INSTALLED -DPRECOMPILED_SEARCH_MORE -m/build/source/src/master.pike  /build/source/bin/make_interpret_functions.pike /build/source/src/interpret_functions.h (method=QQQQQ)
./precompile.sh: line 135: /build/source/src/pike: not found
Failed to find a Pike executable that could run /build/source/bin/make_interpret_functions.pike.
make[1]: *** [Makefile:1273: /build/source/src/interpret_functions_fixed.h] Error 1
make[1]: Leaving directory &#x27;/build/source/src&#x27;
make: *** [Makefile:1202: module_objects] Error 2</pre>

tests.auto-patchelf-structured-log
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/5d62qnbxrba95v8rs53d06aszx90hhdj-ToneLib-Jam-amd64.deb
source root is source
setting SOURCE_DATE_EPOCH to timestamp 1671635213 of file &quot;source/usr/share/pixmaps/ToneLib-Jam.png&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
{&quot;SkipFile&quot;: {&quot;file&quot;: &quot;usr/bin/ToneLib-Jam&quot;, &quot;reason&quot;: &quot;its architecture (x64) differs from target (AArch64)&quot;}}
false</pre>
