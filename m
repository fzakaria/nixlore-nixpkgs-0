From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squashfs-tools: rename from squashfsTools, enable structuredAttrs
Date: Sat, 21 Feb 2026 03:42:15 +0000
Message-ID: <489654.c3938089744@nixpkgs.nixlore.dev>
In-Reply-To: <489654@nixpkgs.nixlore.dev>
References: <489654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489654#issuecomment-3938089744
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 489654`
Commit: [`08b1e715bf37af7bbc477223e0e493870d233b92`](https://github.com/NixOS/nixpkgs/commit/08b1e715bf37af7bbc477223e0e493870d233b92) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/08b1e715bf37af7bbc477223e0e493870d233b92..pull/489654/head))
Merge: [`3c4ce0bc837b13010f8420f8a109a567a53cee6a`](https://github.com/NixOS/nixpkgs/commit/3c4ce0bc837b13010f8420f8a109a567a53cee6a)

Logs: https://github.com/quantenzitrone/nixpkgs-review-gha/actions/runs/22248475408

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- fspy

  :fast_forward: 3 packages blacklisted:

- appimage-run-tests
- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 11 packages failed to build:

- blivet-gui
- blivet-gui.dist
- cisco-packet-tracer_9
- exodus
- hifile
- immersed
- ldtk
- python313Packages.blivet
- python313Packages.blivet.dist
- python314Packages.blivet
- python314Packages.blivet.dist

  :white_check_mark: 218 packages built:

- altair
- altus
- ankama-launcher
- appimage-run
- apptainer
- apptainer-overriden-nixos
- archipelago
- arduino-ide
- artisan
- artix-games-launcher
- badlion-client
- bazecor
- beeper
- betterdiscord-installer
- beyond-all-reason
- bloomrpc
- bluemail
- bootstrap-studio
- buckets
- buttercup-desktop
- cables
- caido
- capacities
- caprine-bin
- cargo-bundle
- chatbox
- chatzone-desktop
- chrysalis
- cider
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
- diffoscope.dist
- diffoscope.man
- diffoscopeMinimal
- diffoscopeMinimal.dist
- diffoscopeMinimal.man
- distrobuilder
- dopamine
- dracut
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
- hamrs
- hamrs-pro
- hamsket
- handheld-daemon-ui
- heptabase
- hey-mail
- heynote
- hoppscotch
- httpie-desktop
- hydralauncher
- insomnia
- irccloud
- jan
- jbrowse
- jet-pilot
- kchat
- keet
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
- nosql-booster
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
- sylk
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
- tests.writers.data.json
- tests.writers.data.toml
- tests.writers.data.yaml
- timeular
- tk-safe
- todoist-electron
- tradingview
- trezor-suite
- tusk
- tutanota-desktop
- udocker
- udocker.dist
- uhk-agent
- uhk-udev-rules
- upscayl
- via
- vial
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

Error logs: `x86_64-linux`

ldtk
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
Archive:  /nix/store/pnb3a6lk6nglw2scwwx4gbbwv42cksqw-ubuntu-distribution.zip
  inflating: LDtk 1.5.3 installer.AppImage
bwrap: setting up uid map: Permission denied</pre>

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- fspy

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 2 packages failed to build:

- exodus
- navicat-premium

  :white_check_mark: 86 packages built:

- appimage-run
- apptainer
- apptainer-overriden-nixos
- archipelago
- buckets
- caido
- cargo-bundle
- code-cursor
- code-cursor-fhs
- dbgate
- deskreen
- diffoscope
- diffoscope.dist
- diffoscope.man
- diffoscopeMinimal
- diffoscopeMinimal.dist
- diffoscopeMinimal.man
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
- mochi
- mqttx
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
- tests.writers.data.json
- tests.writers.data.toml
- tests.writers.data.yaml
- todoist-electron
- trezor-suite
- udocker
- udocker.dist
- vivaldi-ffmpeg-codecs
- wechat
- widevine-cdm
- wootility
- xapp-thumbnailers
- xlights
- xnconvert
- xnviewmp
