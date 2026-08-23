From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dpkg: enable strictDeps, enable structuredAttrs
Date: Sun, 23 Aug 2026 10:16:59 +0000
Message-ID: <555369.c5385482795@nixpkgs.nixlore.dev>
In-Reply-To: <555369@nixpkgs.nixlore.dev>
References: <555369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555369#issuecomment-5385482795
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 555369`
Commit: `ee06a4a96fd6268c500ce2c226f89c2df3ebc823`

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- googleearth-pro
- odoo19
- webull-desktop

  :x: 23 packages failed to build:

- bitscope.chart
- bitscope.console
- bitscope.display
- bitscope.dso
- bitscope.logic
- bitscope.meter
- bitscope.proto
- bitscope.server
- cisco-packet-tracer_9
- expressvpn
- lomiri.lomiri
- lomiri.lomiri-calendar-app
- lomiri.lomiri-indicator-network
- lomiri.lomiri-push-qml
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.teleports
- mblock-mlink
- silverfort-client
- twingate
- upwork
- wonderdraft

  :white_check_mark: 1 test built:

- nixosTests.simple-vm

  :white_check_mark: 350 packages built:

- airtame
- aja-desktop-software
- alfaview
- amdenc
- amf
- android-studio-for-platform (androidStudioForPlatformPackages.stable)
- androidStudioForPlatformPackages.canary
- ipscan (angryipscanner)
- apkg
- appgate-sdp
- apt
- aptakube
- aws-workspaces
- ayatana-indicator-bluetooth
- ayatana-indicator-datetime
- ayatana-indicator-display
- ayatana-indicator-power
- ayatana-indicator-session
- ayatana-indicator-sound
- bdf2psf
- beekeeper-studio
- beyond-identity
- bilibili
- bisq1
- bisq2
- bitcomet
- bitwig-studio (bitwig-studio6)
- bitwig-studio3
- bitwig-studio4
- bitwig-studio5
- bitwig-studio5-unwrapped
- blackfire
- brave
- brave-origin
- breitbandmessung
- calamares
- calamares-nixos
- cargo-deb
- cato-client
- cider-2
- cloudflare-warp
- console-setup
- cozette
- cups-brother-dcp1610wlpr
- cups-brother-dcpl2550dw
- cups-brother-dcpl3550cdw
- cups-brother-dcpt310
- cups-brother-dcpt720dw
- cups-brother-dcpt725dw
- cups-brother-hl1110
- cups-brother-hl1210w
- cups-brother-hl2260d
- cups-brother-hl3140cw
- cups-brother-hl3150cdn
- cups-brother-hl3170cdw
- cups-brother-hll2340dw
- cups-brother-hll2350dw
- cups-brother-hll2375dw
- cups-brother-hll3230cdw
- cups-brother-mfcl2710dw
- cups-brother-mfcl2750dw
- cups-brother-mfcl2800dw
- dcp375cw-cupswrapper
- dcp375cwlpr
- dcp9020cdw-cupswrapper
- dcp9020cdwlpr
- dcpj785dw
- dcpj785dw-cupswrapper
- debian-devscripts
- debootstrap
- debos
- deconz
- deezer-enhanced
- dell-command-configure
- distrobuilder
- dpkg
- easyroam-connect-desktop
- edgetpu-compiler
- eigenwallet
- enpass
- epson-alc1100
- eudic
- feishu
- fflinuxprint
- flashprint
- fxlinuxprint
- fxlinuxprintutil
- gamepad-tool
- git-buildpackage
- gohufont
- greenfoot
- grub2 (grub2_light)
- grub2_efi
- grub2_ieee1275
- grub2_pvgrub_image
- grub2_pvhgrub_image
- grub2_xen
- grub2_xen_pvh
- guymager
- hakuneko
- headset
- hqplayer-desktop
- hydra
- ideamaker
- insync
- insync-nautilus
- intune-portal
- jibri
- jicofo
- jigasi
- jitsi-meet-prosody
- jitsi-videobridge
- keeweb
- kodelife
- koreader
- lexmark-aex
- libayatana-common
- lightworks
- lomiri-qt6.lomiri-app-launch
- lomiri-qt6.lomiri-content-hub
- lomiri-qt6.lomiri-ui-extras
- lomiri-qt6.lomiri-ui-toolkit
- lomiri-qt6.lomiri-url-dispatcher
- lomiri-qt6.morph-browser
- lomiri.libusermetrics
- lomiri.lomiri-app-launch
- lomiri.lomiri-calculator-app
- lomiri.lomiri-camera-app
- lomiri.lomiri-clock-app
- lomiri.lomiri-content-hub
- lomiri.lomiri-docviewer-app
- lomiri.lomiri-filemanager-app
- lomiri.lomiri-gallery-app
- lomiri.lomiri-indicator-datetime
- lomiri.lomiri-mediaplayer-app
- lomiri.lomiri-music-app
- lomiri.lomiri-telephony-service
- lomiri.lomiri-terminal-app
- lomiri.lomiri-ui-extras
- lomiri.lomiri-ui-toolkit
- lomiri.lomiri-url-dispatcher
- lomiri.qtmir
- lunacy
- m32edit
- magicq
- marvin
- mfc465cncupswrapper
- mfc465cnlpr
- mfc5890cncupswrapper
- mfc5890cnlpr
- mfc9140cdncupswrapper
- mfc9140cdnlpr
- mfcj470dw-cupswrapper
- mfcj470dwlpr
- mfcj6510dw-cupswrapper
- mfcj6510dwlpr
- mfcj880dwcupswrapper
- mfcj880dwlpr
- mfcl2700dncupswrapper
- mfcl2720dwcupswrapper
- mfcl2720dwlpr
- mfcl2740dwcupswrapper
- mfcl2740dwlpr
- mfcl3770cdwcupswrapper
- mfcl3770cdwlpr
- mfcl5750dw
- mfcl8690cdwcupswrapper
- mfcl8690cdwlpr
- microsoft-edge
- microsoft-identity-broker
- modelio
- molly-guard
- mongodb-compass
- morgen
- multiviewer-for-f1
- museeks
- networkaudiod
- nxwitness-client
- ocenaudio
- odafileconverter
- odoo18
- onlyoffice-desktopeditors
- os-prober
- pantum-driver
- parsec-bin
- pcsc-safenet
- pdfstudio2021
- pdfstudio2022
- pdfstudio2023
- pdfstudio2024
- pdfstudioviewer
- pdftowrite
- perlPackages.pacup (perl5Packages.pacup)
- picoscope
- pike
- pixeluvo
- plex
- plexRaw
- polar-bookshelf
- polar-bookshelf1
- positron-bin
- proton-authenticator-bin
- proton-pass
- protonmail-desktop
- python313Packages.python-apt
- python314Packages.python-apt
- qq
- qqmusic
- reqable
- rescuetime
- rovium
- slack
- speedify
- spotube
- sslmate-agent
- standardnotes
- staruml
- synology-drive-client
- tableplus
- tana
- terra-station
- tests.auto-patchelf-hook.withStructuredAttrs
- tests.auto-patchelf-hook.withoutStructuredAttrs
- tests.auto-patchelf-structured-log
- tests.buildFHSEnv.liblzma
- tests.buildFHSEnv.libtinfo
- tests.hardeningFlags-clang.allExplicitDisabledBindNow
- tests.hardeningFlags-clang.allExplicitDisabledFortify
- tests.hardeningFlags-clang.allExplicitDisabledStackClashProtection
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
- tests.hardeningFlags-clang.stackClashProtectionExplicitDisabled
- tests.hardeningFlags-clang.stackClashProtectionStdenvUnsupp
- tests.hardeningFlags-clang.stackProtectorExplicitDisabled
- tests.hardeningFlags-clang.stackProtectorExplicitEnabled
- tests.hardeningFlags-clang.stackProtectorRedisabledEnv
- tests.hardeningFlags-clang.stackProtectorReenabledEnv
- tests.hardeningFlags-clang.stackProtectorReenabledFromAllEnv
- tests.hardeningFlags-clang.stackProtectorStdenvUnsupp
- tests.hardeningFlags-clang.stackProtectorUnsupportedEnabledEnv
- tests.hardeningFlags.allExplicitDisabledBindNow (tests.hardeningFlags-gcc.allExplicitDisabledBindNow)
- tests.hardeningFlags.allExplicitDisabledFortify (tests.hardeningFlags-gcc.allExplicitDisabledFortify)
- tests.hardeningFlags.allExplicitDisabledStackClashProtection (tests.hardeningFlags-gcc.allExplicitDisabledStackClashProtection)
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
- tests.hardeningFlags.stackClashProtectionExplicitDisabled (tests.hardeningFlags-gcc.stackClashProtectionExplicitDisabled)
- tests.hardeningFlags.stackClashProtectionExplicitEnabled (tests.hardeningFlags-gcc.stackClashProtectionExplicitEnabled)
- tests.hardeningFlags.stackClashProtectionStdenvUnsupp (tests.hardeningFlags-gcc.stackClashProtectionStdenvUnsupp)
- tests.hardeningFlags.stackProtectorExplicitDisabled (tests.hardeningFlags-gcc.stackProtectorExplicitDisabled)
- tests.hardeningFlags.stackProtectorExplicitEnabled (tests.hardeningFlags-gcc.stackProtectorExplicitEnabled)
- tests.hardeningFlags.stackProtectorRedisabledEnv (tests.hardeningFlags-gcc.stackProtectorRedisabledEnv)
- tests.hardeningFlags.stackProtectorReenabledEnv (tests.hardeningFlags-gcc.stackProtectorReenabledEnv)
- tests.hardeningFlags.stackProtectorReenabledFromAllEnv (tests.hardeningFlags-gcc.stackProtectorReenabledFromAllEnv)
- tests.hardeningFlags.stackProtectorStdenvUnsupp (tests.hardeningFlags-gcc.stackProtectorStdenvUnsupp)
- tests.hardeningFlags.stackProtectorUnsupportedEnabledEnv (tests.hardeningFlags-gcc.stackProtectorUnsupportedEnabledEnv)
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
- texturepacker
- thedesk
- ticktick
- timeshift
- todesk
- tonelib-gfx
- tonelib-jam
- tonelib-metal
- tonelib-noisereducer
- touchosc
- trillian-im
- typora
- ubports-click
- unifi
- unifont
- unityhub
- unixodbcDrivers.msodbcsql17
- unixodbcDrivers.msodbcsql18
- unixodbcDrivers.redshift
- uw-ttyp0
- viber
- waveterm
- wechat-uos
- wemeet
- wkhtmltopdf
- woeusb
- woeusb-ng
- x32edit
- xmind
- xunlei-uos
- z-library-desktop
- zepp-simulator

---

lomiri.lomiri-indicator-network
<pre>
 1 FAILED TEST

    Start 2: unit-tests
2/2 Test #2: unit-tests .......................   Passed    2.97 sec

50% tests passed, 1 tests failed out of 2

Total Test time (real) = 416.95 sec

The following tests FAILED:
	  1 - integration-tests (Failed)
Errors while running CTest
make[3]: *** [CMakeFiles/check.dir/build.make:70: CMakeFiles/check] Error 8
make[3]: Leaving directory &#x27;/build/source/build&#x27;
make[2]: *** [CMakeFiles/Makefile2:731: CMakeFiles/check.dir/all] Error 2
make[2]: Leaving directory &#x27;/build/source/build&#x27;
make[1]: *** [CMakeFiles/Makefile2:738: CMakeFiles/check.dir/rule] Error 2
make[1]: Leaving directory &#x27;/build/source/build&#x27;
make: *** [Makefile:192: check] Error 2</pre>

`lomiri.lomiri-indicator-network` was a transient failure (see below), the other failed builds are unfree packages.
