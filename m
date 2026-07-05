From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squashfs-tools: rename from squashfsTools, enable structuredAttrs
Date: Sun, 05 Jul 2026 04:01:12 +0000
Message-ID: <489654.c4884769613@nixpkgs.nixlore.dev>
In-Reply-To: <489654@nixpkgs.nixlore.dev>
References: <489654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489654#issuecomment-4884769613
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ac985e1`](https://github.com/Defelo/nixpkgs-review-gha/commit/ac985e1d141cc79d2534cb297b5a43c1fdf9493b))

Command: `nixpkgs-review pr 489654`
Commit: [`9cc4b621b047c1f19185cc3fe68fe264b4ecdb0b`](https://github.com/NixOS/nixpkgs/commit/9cc4b621b047c1f19185cc3fe68fe264b4ecdb0b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9cc4b621b047c1f19185cc3fe68fe264b4ecdb0b..pull/489654/head))
Merge: [`7fb27db36740dce89affc6a699550cd953cf5205`](https://github.com/NixOS/nixpkgs/commit/7fb27db36740dce89affc6a699550cd953cf5205)

Triggered by @quantenzitrone (74491719)
Logs: https://github.com/quantenzitrone/nixpkgs-review-gha/actions/runs/28726437478/attempts/1

---
### `x86_64-linux`
:fast_forward: 1 package marked as broken and skipped:

- fspy
:fast_forward: 3 packages blacklisted:

- appimage-run-tests
- nixos-install-tools
- tests.nixos-functions.nixos-test
:x: 5 packages failed to build:

- cisco-packet-tracer_9
- exodus
- heptabase
- ldtk
- nosql-booster
:white_check_mark: 221 packages built:

- altair
- altus
- ankama-launcher
- apidog
- appimage-run
- apptainer
- apptainer-overriden-nixos
- archipelago
- archon-lite
- arduino-ide
- artisan
- artix-games-launcher
- awakened-poe-trade
- badlion-client
- bazecor
- beeper
- betterdiscord-installer
- beyond-all-reason
- blivet-gui
- bloomrpc
- bluemail
- bootstrap-studio
- buckets
- buttercup-desktop
- cables
- caido-desktop
- capacities
- caprine-bin
- cargo-bundle
- chatzone-desktop
- chrysalis
- clash-nyanpasu
- clickup
- clockify
- code-cursor
- code-cursor-fhs
- codux
- cozy-drive
- crypto-org-wallet
- cubelify
- cura-appimage
- davinci-resolve
- davinci-resolve-studio
- dbgate
- deskreen
- diffoscope
- diffoscopeMinimal
- distrobuilder
- dracut
- edhm-ui
- electron-mail
- everdo
- fastmail-desktop
- fflogs
- fiddler-everywhere
- firefly-desktop
- flexoptix-app
- fluent-reader
- framesh
- freelens-bin
- ftb-app
- gdevelop
- gdlauncher-carbon
- gearlever
- golden-cheetah-bin
- gsender
- hamrs
- hamrs-pro
- hamsket
- handheld-daemon-ui
- hey-mail
- heynote
- hifile
- hoppscotch
- httpie-desktop
- hydralauncher
- immersed
- insomnia
- irccloud
- jan
- jbrowse
- jet-pilot
- kchat
- keet
- kirimoto
- kmeet
- krunker
- labymod-launcher
- lbry
- ledger-live-desktop
- lens
- listen1
- lmath
- lmstudio
- losslesscut-bin
- lunar-client
- lunatask
- lycheeslicer
- mathpix-snipping-tool
- mendeley
- mobilecoin-wallet
- mochi
- mockoon
- molotov
- motrix
- mqttx
- muffon
- mycrypto
- navicat-premium
- nextcloud-talk-desktop
- nixpkgs-manual
- nordpass
- nosql-workbench
- notable
- notesnook
- notion-app-enhanced
- nuclear
- osu-lazer-bin
- p3x-onenote
- paperlib
- parsify
- pcloud
- pinokio
- plex-desktop
- plex-htpc
- plexamp
- protonup-qt
- proxyman
- pureref
- python313Packages.blivet
- python314Packages.blivet
- qidi-slicer-bin
- qidi-studio
- quba
- quiet
- railway-wallet
- rambox
- raven-reader
- redact
- remnote
- requestly
- revolt-desktop
- ripcord
- saleae-logic-2
- simplex-chat-desktop
- singularity
- singularity-overriden-nixos
- sleek-todo
- snipaste
- sonixd
- sozi
- spotify
- spotifywm
- squashfs-tools
- ssb-patchwork
- starc
- status-im
- steam-art-manager
- steam-rom-manager
- sunsama
- termius
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.replaceVars.replaceVars.succeeds
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.replaceVars.replaceVarsWith.succeeds
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.substitute.legacySingleArg
- tests.substitute.legacySingleReplace
- tests.substitute.legacyString
- tests.substitute.legacyVar
- tests.substitute.substitutions
- tests.testers.testEqualContents.emptyFileAndDir
- tests.testers.testEqualContents.equalDir
- tests.testers.testEqualContents.equalExe
- tests.testers.testEqualContents.fileDiff
- tests.testers.testEqualContents.fileMissing
- tests.testers.testEqualContents.nonExistentPath
- tests.testers.testEqualContents.unequalExe
- tests.testers.testEqualContents.unequalExeInDir
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tests.trivial-builders.symlinkJoin.symlinkJoin-structured-attrs
- tests.writers.data.json
- tests.writers.data.toml
- tests.writers.data.yaml
- timeular
- tk-safe
- todoist-electron
- tradingview
- trezor-suite
- trucky
- tusk
- tutanota-desktop
- udocker
- uhk-agent
- uhk-udev-rules
- upscayl
- via
- vial
- vita3k
- vivaldi-ffmpeg-codecs
- volanta
- wechat
- wootility
- wowup-cf
- xapp-thumbnailers
- xlights
- xnconvert
- xnviewmp
- zecwallet-lite
- zettlr
- zoho-mail-desktop

---
### `aarch64-linux`
:fast_forward: 1 package marked as broken and skipped:

- fspy
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:x: 1 package failed to build:

- exodus
:white_check_mark: 87 packages built:

- appimage-run
- apptainer
- apptainer-overriden-nixos
- archipelago
- archon-lite
- awakened-poe-trade
- buckets
- caido-desktop
- cargo-bundle
- code-cursor
- code-cursor-fhs
- dbgate
- deskreen
- diffoscope
- diffoscopeMinimal
- distrobuilder
- dracut
- fflogs
- freelens-bin
- ftb-app
- gdlauncher-carbon
- gearlever
- hamrs
- hamrs-pro
- httpie-desktop
- hydralauncher
- immersed
- lmstudio
- mochi
- mqttx
- navicat-premium
- nixpkgs-manual
- notesnook
- p3x-onenote
- parsify
- requestly
- revolt-desktop
- simplex-chat-desktop
- singularity
- singularity-overriden-nixos
- squashfs-tools
- status-im
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.replaceVars.replaceVars.succeeds
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.replaceVars.replaceVarsWith.succeeds
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.substitute.legacySingleArg
- tests.substitute.legacySingleReplace
- tests.substitute.legacyString
- tests.substitute.legacyVar
- tests.substitute.substitutions
- tests.testers.testEqualContents.emptyFileAndDir
- tests.testers.testEqualContents.equalDir
- tests.testers.testEqualContents.equalExe
- tests.testers.testEqualContents.fileDiff
- tests.testers.testEqualContents.fileMissing
- tests.testers.testEqualContents.nonExistentPath
- tests.testers.testEqualContents.unequalExe
- tests.testers.testEqualContents.unequalExeInDir
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tests.trivial-builders.symlinkJoin.symlinkJoin-structured-attrs
- tests.writers.data.json
- tests.writers.data.toml
- tests.writers.data.yaml
- todoist-electron
- trezor-suite
- trucky
- udocker
- vivaldi-ffmpeg-codecs
- wechat
- widevine-cdm
- wootility
- xapp-thumbnailers
- xlights
- xnconvert
- xnviewmp

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 37 packages built:

- diffoscope
- diffoscopeMinimal
- nixpkgs-manual
- squashfs-tools
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.replaceVars.replaceVars.succeeds
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.replaceVars.replaceVarsWith.succeeds
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.substitute.legacySingleArg
- tests.substitute.legacySingleReplace
- tests.substitute.legacyString
- tests.substitute.legacyVar
- tests.substitute.substitutions
- tests.testers.testEqualContents.emptyFileAndDir
- tests.testers.testEqualContents.equalDir
- tests.testers.testEqualContents.equalExe
- tests.testers.testEqualContents.fileDiff
- tests.testers.testEqualContents.fileMissing
- tests.testers.testEqualContents.nonExistentPath
- tests.testers.testEqualContents.unequalExe
- tests.testers.testEqualContents.unequalExeInDir
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tests.trivial-builders.symlinkJoin.symlinkJoin-structured-attrs
- tests.writers.data.json
- tests.writers.data.toml
- tests.writers.data.yaml
