From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpkg: 1.23.5 -> 1.23.6
Date: Mon, 09 Mar 2026 11:34:24 +0000
Message-ID: <498019.c4023115019@nixpkgs.nixlore.dev>
In-Reply-To: <498019@nixpkgs.nixlore.dev>
References: <498019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498019#issuecomment-4023115019
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 498019`
Commit: [`e1c1d7f0adaf3f981eee4c56a9e8ea3351553028`](https://github.com/NixOS/nixpkgs/commit/e1c1d7f0adaf3f981eee4c56a9e8ea3351553028) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e1c1d7f0adaf3f981eee4c56a9e8ea3351553028..pull/498019/head))
Merge: [`0a24e98fbbbfc37da84f6bb43a7659f7e2c3a5e2`](https://github.com/NixOS/nixpkgs/commit/0a24e98fbbbfc37da84f6bb43a7659f7e2c3a5e2)

Logs: https://github.com/axodentally/nixpkgs-review-gha/actions/runs/22846778542

---
### `x86_64-linux`

  :fast_forward: 7 packages marked as broken and skipped:

- beekeeper-studio
- cisco-packet-tracer_8
- deltatouch
- gfie
- googleearth-pro
- lomiri.morph-browser
- lomiri.morph-browser.doc

  :x: 26 packages failed to build:

- aws-workspaces
- bitscope.chart
- bitscope.console
- bitscope.display
- bitscope.dso
- bitscope.logic
- bitscope.meter
- bitscope.proto
- bitscope.server
- blackfire
- cisco-packet-tracer_9
- hqplayer-desktop
- hqplayer-desktop.doc
- ideamaker
- mblock-mlink
- mfcl8690cdwcupswrapper
- mfcl8690cdwlpr
- mullvad-vpn
- odafileconverter
- roam-research
- silverfort-client
- speedify
- tests.buildFHSEnv.liblzma
- tests.buildFHSEnv.libtinfo
- upwork
- wonderdraft

  :white_check_mark: 348 packages built:

- airtame
- aja-desktop-software
- alfaview
- amdenc
- amf
- android-studio-for-platform (androidStudioForPlatformPackages.stable)
- androidStudioForPlatformPackages.canary
- ipscan (angryipscanner)
- apkg
- apkg.dist
- appgate-sdp
- apt
- apt.dev
- apt.doc
- apt.man
- aptakube
- ayatana-indicator-bluetooth
- ayatana-indicator-datetime
- ayatana-indicator-display
- ayatana-indicator-power
- ayatana-indicator-session
- ayatana-indicator-sound
- bdf2psf
- beyond-identity
- bilibili
- bisq2
- bitcomet
- bitwig-studio (bitwig-studio5)
- bitwig-studio3
- bitwig-studio4
- bitwig-studio5-unwrapped
- brave
- breitbandmessung
- cargo-deb
- cato-client
- cider-2
- cloudflare-warp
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
- expressvpn
- feishu
- fflinuxprint
- flashprint
- fxlinuxprint
- fxlinuxprintutil
- gamepad-tool
- git-buildpackage
- git-buildpackage.dist
- gohufont
- greenfoot
- guymager
- hakuneko
- headset
- hydra
- hydra.doc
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
- lomiri.libusermetrics
- lomiri.libusermetrics.dev
- lomiri.libusermetrics.doc
- lomiri.lomiri
- lomiri.lomiri-app-launch
- lomiri.lomiri-app-launch.dev
- lomiri.lomiri-app-launch.doc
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
- lunacy
- m32edit
- mailspring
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
- microsoft-edge
- microsoft-identity-broker
- molly-guard
- mongodb-compass
- morgen
- multiviewer-for-f1
- museeks
- networkaudiod
- nxwitness-client
- ocenaudio
- odoo
- odoo.dist
- odoo18
- odoo18.dist
- onlyoffice-desktopeditors
- pantum-driver
- parsec-bin
- pcsc-safenet
- pdfstudio2021
- pdfstudio2022
- pdfstudio2023
- pdfstudio2024
- pdfstudioviewer
- pdftowrite
- pdftowrite.dist
- perlPackages.pacup (perl5Packages.pacup)
- picoscope
- pike
- pixeluvo
- plex
- plexRaw
- plexRaw.basedb
- polar-bookshelf
- polar-bookshelf1
- positron-bin
- proton-authenticator
- proton-pass
- protonmail-desktop
- python313Packages.python-apt
- python313Packages.python-apt.dist
- python314Packages.python-apt
- python314Packages.python-apt.dist
- qq
- qqmusic
- reqable
- rescuetime
- rovium
- slack
- spacedrive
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
- texturepacker
- thedesk
- ticktick
- todesk
- tonelib-gfx
- tonelib-jam
- tonelib-metal
- tonelib-noisereducer
- touchosc
- trillian-im
- twingate
- typora
- ubports-click
- unifi
- unigine-superposition
- unityhub
- unixODBCDrivers.msodbcsql17
- unixODBCDrivers.msodbcsql18
- unixODBCDrivers.redshift
- uw-ttyp0
- viber
- waveterm
- webull-desktop
- wechat-uos
- wemeet
- wkhtmltopdf
- x32edit
- xmind
- xunlei-uos
- z-library-desktop
- zepp-simulator

---

Error logs: `x86_64-linux`

mullvad-vpn
<pre>    libgcc_s.so.1 -&gt; found: /nix/store/97rn2wpm09db8278qzjvbss9ybxhfsxf-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/wxyn8d3m8g4fnn6xazinjwhzhzdg6wib-systemd-259/lib:/nix/store/wwckb31fcbwj479g7qwcb3b7cv6416pf-libglvnd-1.7.0/lib:/nix/store/lh7fjlg3hibml1737h30b5n8yc6v4y0z-libnotify-0.8.8/lib:/nix/store/jyp1y3jpr51plj4kl7khyc61pnfzlnq9-libappindicator-gtk3-12.10.1+20.10.20200706.1/lib:/nix/store/jcc9imfj4samq59gwsskxalcd9rjicip-wayland-1.24.0/lib:/nix/store/j057drxjcwss3k4d6c9glkqaj5cv5wf5-dbus-1.16.2-lib/lib:/nix/store/97rn2wpm09db8278qzjvbss9ybxhfsxf-gcc-15.2.0-libgcc/lib
setting interpreter of /nix/store/gfir3gn20b8cg3rkr9q5yixlz8bjzrqn-mullvad-vpn-2025.14/share/mullvad/resources/mullvad-setup
searching for dependencies of /nix/store/gfir3gn20b8cg3rkr9q5yixlz8bjzrqn-mullvad-vpn-2025.14/share/mullvad/resources/mullvad-setup
    libgcc_s.so.1 -&gt; found: /nix/store/97rn2wpm09db8278qzjvbss9ybxhfsxf-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/wxyn8d3m8g4fnn6xazinjwhzhzdg6wib-systemd-259/lib:/nix/store/wwckb31fcbwj479g7qwcb3b7cv6416pf-libglvnd-1.7.0/lib:/nix/store/lh7fjlg3hibml1737h30b5n8yc6v4y0z-libnotify-0.8.8/lib:/nix/store/jyp1y3jpr51plj4kl7khyc61pnfzlnq9-libappindicator-gtk3-12.10.1+20.10.20200706.1/lib:/nix/store/jcc9imfj4samq59gwsskxalcd9rjicip-wayland-1.24.0/lib:/nix/store/97rn2wpm09db8278qzjvbss9ybxhfsxf-gcc-15.2.0-libgcc/lib
setting interpreter of /nix/store/gfir3gn20b8cg3rkr9q5yixlz8bjzrqn-mullvad-vpn-2025.14/share/mullvad/resources/openvpn
searching for dependencies of /nix/store/gfir3gn20b8cg3rkr9q5yixlz8bjzrqn-mullvad-vpn-2025.14/share/mullvad/resources/openvpn
setting RPATH to: /nix/store/wxyn8d3m8g4fnn6xazinjwhzhzdg6wib-systemd-259/lib:/nix/store/wwckb31fcbwj479g7qwcb3b7cv6416pf-libglvnd-1.7.0/lib:/nix/store/lh7fjlg3hibml1737h30b5n8yc6v4y0z-libnotify-0.8.8/lib:/nix/store/jyp1y3jpr51plj4kl7khyc61pnfzlnq9-libappindicator-gtk3-12.10.1+20.10.20200706.1/lib:/nix/store/jcc9imfj4samq59gwsskxalcd9rjicip-wayland-1.24.0/lib
auto-patchelf: 0 dependencies could not be satisfied
making symlink relative: /nix/store/gfir3gn20b8cg3rkr9q5yixlz8bjzrqn-mullvad-vpn-2025.14/bin/.mullvad-vpn-wrapped
making symlink relative: /nix/store/gfir3gn20b8cg3rkr9q5yixlz8bjzrqn-mullvad-vpn-2025.14/bin/.mullvad-gui-wrapped
making symlink relative: /nix/store/gfir3gn20b8cg3rkr9q5yixlz8bjzrqn-mullvad-vpn-2025.14/bin/mullvad-problem-report
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 2025.14 in the output of the command /nix/store/gfir3gn20b8cg3rkr9q5yixlz8bjzrqn-mullvad-vpn-2025.14/bin/mullvad-vpn --version
[257:0309/102000.780336:FATAL:sandbox/linux/suid/client/setuid_sandbox_host.cc:169] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I&#x27;m aborting now. You need to make sure that {{storeDir}}/share/mullvad/chrome-sandbox is owned by root and has mode 4755.
Did not find version 2025.14 in the output of the command /nix/store/gfir3gn20b8cg3rkr9q5yixlz8bjzrqn-mullvad-vpn-2025.14/bin/mullvad-vpn --help
[268:0309/102001.415046:FATAL:sandbox/linux/suid/client/setuid_sandbox_host.cc:169] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I&#x27;m aborting now. You need to make sure that {{storeDir}}/share/mullvad/chrome-sandbox is owned by root and has mode 4755.</pre>

speedify
<pre>          PosixPath(&#x27;/nix/store/kbw2j1vag664b3sj3rjwz9v53cqx87sb-gcc-wrapper-15.2.0/lib&#x27;),
          PosixPath(&#x27;/nix/store/4yi6jj75bb5hhdzpzlxfyf69d35wsf2x-binutils-wrapper-2.44/lib&#x27;),
          PosixPath(&#x27;/nix/store/k870vxfbxawhyx2726aygb5v5is4si4b-procps-4.0.6/lib&#x27;),
          PosixPath(&#x27;/nix/store/jjrsxsqx7v983xz78ilrgdg5w31ss462-net-tools-2.10/lib&#x27;)],
 &#x27;paths&#x27;: [PosixPath(&#x27;/nix/store/v13lmicfksqwjr7rb4wih4w905rg8xiy-speedify-15.8.2-12611&#x27;)],
 &#x27;preserve_origin&#x27;: False,
 &#x27;recursive&#x27;: True,
 &#x27;runtime_dependencies&#x27;: [],
 &#x27;structured_logs&#x27;: False}
setting interpreter of /nix/store/v13lmicfksqwjr7rb4wih4w905rg8xiy-speedify-15.8.2-12611/share/speedify/speedify_cli
searching for dependencies of /nix/store/v13lmicfksqwjr7rb4wih4w905rg8xiy-speedify-15.8.2-12611/share/speedify/speedify_cli
    libgcc_s.so.1 -&gt; not found!
setting interpreter of /nix/store/v13lmicfksqwjr7rb4wih4w905rg8xiy-speedify-15.8.2-12611/share/speedify/speedify
searching for dependencies of /nix/store/v13lmicfksqwjr7rb4wih4w905rg8xiy-speedify-15.8.2-12611/share/speedify/speedify
    libgcc_s.so.1 -&gt; not found!
auto-patchelf: 2 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libgcc_s.so.1 wanted by /nix/store/v13lmicfksqwjr7rb4wih4w905rg8xiy-speedify-15.8.2-12611/share/speedify/speedify_cli
error: auto-patchelf could not satisfy dependency libgcc_s.so.1 wanted by /nix/store/v13lmicfksqwjr7rb4wih4w905rg8xiy-speedify-15.8.2-12611/share/speedify/speedify
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing=&quot;foo.so.1 bar.so etc.so&quot;`.</pre>

tests.buildFHSEnv.liblzma
<pre>original ldd output is:
ldd: $warning: you do not have execution permission for `/nix/store/ddf56c12k6s275rsnr5vdg6zr6bf71g4-libxml2.so.2.9.14-fetcher&#x27;
	linux-vdso.so.1 (0x00007ffff7fc2000)
	libicuuc.so.72 =&gt; not found
	libz.so.1 =&gt; not found
	liblzma.so.5 =&gt; not found
	libm.so.6 =&gt; /nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/libm.so.6 (0x00007ffff7d18000)
	libc.so.6 =&gt; /nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/libc.so.6 (0x00007ffff7a00000)
	/nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib64/ld-linux-x86-64.so.2 (0x00007ffff7fc4000)
bwrap: setting up uid map: Permission denied</pre>

tests.buildFHSEnv.libtinfo
<pre>original ldd output is:
ldd: $warning: you do not have execution permission for `/nix/store/l5d35s2yywqq9wni7b3f6jag0ag0jy9b-libedit.so.2.0.70-fetcher&#x27;
	linux-vdso.so.1 (0x00007ffff7fc2000)
	libtinfo.so.6 =&gt; not found
	libbsd.so.0 =&gt; not found
	libc.so.6 =&gt; /nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/libc.so.6 (0x00007ffff7c00000)
	/nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib64/ld-linux-x86-64.so.2 (0x00007ffff7fc4000)
bwrap: setting up uid map: Permission denied</pre>

---
### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- beekeeper-studio
- deltatouch
- lomiri.morph-browser
- lomiri.morph-browser.doc

  :x: 7 packages failed to build:

- blackfire
- hqplayer-desktop
- hqplayer-desktop.doc
- mullvad-vpn
- pike
- silverfort-client
- tests.auto-patchelf-structured-log

  :white_check_mark: 220 packages built:

- airtame
- apkg
- apkg.dist
- appgate-sdp
- apt
- apt.dev
- apt.doc
- apt.man
- ayatana-indicator-bluetooth
- ayatana-indicator-datetime
- ayatana-indicator-display
- ayatana-indicator-power
- ayatana-indicator-session
- ayatana-indicator-sound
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
- libayatana-common
- lomiri.libusermetrics
- lomiri.libusermetrics.dev
- lomiri.libusermetrics.doc
- lomiri.lomiri
- lomiri.lomiri-app-launch
- lomiri.lomiri-app-launch.dev
- lomiri.lomiri-app-launch.doc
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
- lunacy
- m32edit
- marvin
- mlxbf-bootimages
- molly-guard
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

mullvad-vpn
<pre>setting interpreter of /nix/store/l7xqz805768jjzhcqh3glsaa989m78z4-mullvad-vpn-2025.14/share/mullvad/resources/mullvad-setup
searching for dependencies of /nix/store/l7xqz805768jjzhcqh3glsaa989m78z4-mullvad-vpn-2025.14/share/mullvad/resources/mullvad-setup
    libgcc_s.so.1 -&gt; found: /nix/store/kzymx3z7kaipzfjf1avkpvn68179nzgs-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/wga0h1lzkv4lgjbpsr7idjcp8cxa3cag-systemd-259/lib:/nix/store/c63alr7rhak4lr5x7cbcd89v6wnk7m5l-libglvnd-1.7.0/lib:/nix/store/9i9ljnhax0djr9x21s8lhz36ki05n92q-libnotify-0.8.8/lib:/nix/store/4mbzqx4agfyd9ljv3djam7b6dql0c3lx-libappindicator-gtk3-12.10.1+20.10.20200706.1/lib:/nix/store/ar6ibrfpqxrkaaw3knbkrds799pahcm6-wayland-1.24.0/lib:/nix/store/kzymx3z7kaipzfjf1avkpvn68179nzgs-gcc-15.2.0-libgcc/lib
setting interpreter of /nix/store/l7xqz805768jjzhcqh3glsaa989m78z4-mullvad-vpn-2025.14/share/mullvad/resources/openvpn
searching for dependencies of /nix/store/l7xqz805768jjzhcqh3glsaa989m78z4-mullvad-vpn-2025.14/share/mullvad/resources/openvpn
setting RPATH to: /nix/store/wga0h1lzkv4lgjbpsr7idjcp8cxa3cag-systemd-259/lib:/nix/store/c63alr7rhak4lr5x7cbcd89v6wnk7m5l-libglvnd-1.7.0/lib:/nix/store/9i9ljnhax0djr9x21s8lhz36ki05n92q-libnotify-0.8.8/lib:/nix/store/4mbzqx4agfyd9ljv3djam7b6dql0c3lx-libappindicator-gtk3-12.10.1+20.10.20200706.1/lib:/nix/store/ar6ibrfpqxrkaaw3knbkrds799pahcm6-wayland-1.24.0/lib
auto-patchelf: 0 dependencies could not be satisfied
making symlink relative: /nix/store/l7xqz805768jjzhcqh3glsaa989m78z4-mullvad-vpn-2025.14/bin/.mullvad-vpn-wrapped
making symlink relative: /nix/store/l7xqz805768jjzhcqh3glsaa989m78z4-mullvad-vpn-2025.14/bin/.mullvad-gui-wrapped
making symlink relative: /nix/store/l7xqz805768jjzhcqh3glsaa989m78z4-mullvad-vpn-2025.14/bin/mullvad-problem-report
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 2025.14 in the output of the command /nix/store/l7xqz805768jjzhcqh3glsaa989m78z4-mullvad-vpn-2025.14/bin/mullvad-vpn --version
[257:0309/093810.704449:FATAL:sandbox/linux/suid/client/setuid_sandbox_host.cc:169] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I&#x27;m aborting now. You need to make sure that {{storeDir}}/share/mullvad/chrome-sandbox is owned by root and has mode 4755.
[265:0309/093810.815786:ERROR:content/app/content_main_runner_impl.cc:459] Failed to initialize cpuinfo
Did not find version 2025.14 in the output of the command /nix/store/l7xqz805768jjzhcqh3glsaa989m78z4-mullvad-vpn-2025.14/bin/mullvad-vpn --help
[268:0309/093811.040093:FATAL:sandbox/linux/suid/client/setuid_sandbox_host.cc:169] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I&#x27;m aborting now. You need to make sure that {{storeDir}}/share/mullvad/chrome-sandbox is owned by root and has mode 4755.
[276:0309/093811.130769:ERROR:content/app/content_main_runner_impl.cc:459] Failed to initialize cpuinfo</pre>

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
