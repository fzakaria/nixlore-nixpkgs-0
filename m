From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: fix substring match incorrectly skipping host directories
Date: Thu, 07 May 2026 06:32:22 +0000
Message-ID: <517535.c4394658747@nixpkgs.nixlore.dev>
In-Reply-To: <517535@nixpkgs.nixlore.dev>
References: <517535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517535#issuecomment-4394658747
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517535`
Commit: [`d43ff35013e056f6641d0ed46469e786fcf63d1f`](https://github.com/NixOS/nixpkgs/commit/d43ff35013e056f6641d0ed46469e786fcf63d1f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d43ff35013e056f6641d0ed46469e786fcf63d1f..pull/517535/head))
Merge: [`53b91d4640a5247562f337c83bb12809293b5570`](https://github.com/NixOS/nixpkgs/commit/53b91d4640a5247562f337c83bb12809293b5570)

Logs: https://github.com/JamieMagee/nixpkgs-review-gha/actions/runs/25476530777

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- fspy

  :fast_forward: 1 package blacklisted:

- appimage-run-tests

  :x: 108 packages failed to build:

- aja-desktop-software
- arma3-unix-launcher
- aws-workspaces
- bitscope.chart
- bitscope.console
- bitscope.display
- bitscope.dso
- bitscope.logic
- bitscope.meter
- bitscope.proto
- bitscope.server
- bottles
- bs-manager
- c2000-cgt
- celestegame
- cisco-packet-tracer_9
- cockroachdb
- decent-sampler
- faugus-launcher
- game-rs
- heptabase
- heroic
- heroic-unwrapped
- immersed
- itch
- jai
- jetbrains-toolbox
- keet
- kingstvis
- kodiPackages.steam-launcher
- ldtk
- lutris
- lutris-free
- me3
- minigalaxy
- minigalaxy.dist
- msecli
- nero-umu
- pixinsight
- playonlinux
- plex-desktop
- protontricks
- protontricks.dist
- quartus-prime-lite
- quba
- quiet
- railway-wallet
- rambox
- raven-reader
- recaf-launcher
- redact
- remnote
- requestly
- rimsort
- saleae-logic-2
- shticker-book-unwritten
- sidequest
- simplex-chat-desktop
- sleek-todo
- snipaste
- sonixd
- sozi
- ssb-patchwork
- starc
- status-im
- steam
- steam-art-manager
- steam-rom-manager
- steam-run
- steam-run-free
- steam-tui
- steamcmd
- stm32cubemx
- sunsama
- svp
- teensyduino
- tests.buildFHSEnv.liblzma
- tests.buildFHSEnv.libtinfo
- timeular
- todesk
- todoist-electron
- trezor-suite
- trucky
- tusk
- tutanota-desktop
- umu-launcher
- unigine-superposition
- unityhub
- unvanquished
- upscayl
- via
- vmware-workstation
- volanta
- vscode-fhs
- wechat
- wechat-uos
- wootility
- wowup-cf
- xivlauncher
- xlights
- xnconvert
- xnviewmp
- xunlei-uos
- zecwallet-lite
- zed-editor-fhs
- zettlr
- zoho-mail-desktop
- zoom-us

  :white_check_mark: 159 packages built:

- acli
- altair
- altus
- android-studio (androidStudioPackages.stable)
- android-studio-for-platform (androidStudioForPlatformPackages.stable)
- androidStudioForPlatformPackages.canary
- androidStudioPackages.beta
- androidStudioPackages.canary
- androidStudioPackages.dev
- ankama-launcher
- anki-bin
- antigravity-fhs
- apidog
- appimage-run
- arduino
- arduino-ci
- arduino-cli
- arduino-core
- arduino-ide
- artisan
- artix-games-launcher
- badlion-client
- bazecor
- beeper
- betterdiscord-installer
- beyond-all-reason
- beyond-identity
- bigpemu
- bitcomet
- bloomrpc
- bolt-launcher
- bootstrap-studio
- buckets
- buttercup-desktop
- cables
- caido-desktop
- caja-dropbox
- capacities
- caprine-bin
- chatbox
- chatzone-desktop
- chrysalis
- clash-nyanpasu
- clickup
- clockify
- code-cursor-fhs
- codux
- conda
- cozy-drive
- crypto-org-wallet
- cubelify
- cura-appimage
- davinci-resolve
- davinci-resolve-studio
- dbgate
- deskreen
- dopamine
- dropbox
- dropbox-cli
- dropbox-cli.nautilusExtension
- electron-fiddle
- electron-mail
- envision
- esphome
- esphome.dist
- everdo
- expressvpn
- fahclient
- fflogs
- fiddler-everywhere
- firefly-desktop
- flexoptix-app
- fluent-reader
- framesh
- freelens-bin
- ftb-app
- gdevelop
- gearlever
- golden-cheetah-bin
- gsender
- hamrs
- hamrs-pro
- hamsket
- handheld-daemon-ui
- heynote
- hifile
- hoppscotch
- hover
- httpie-desktop
- hydralauncher
- insomnia
- insync
- irccloud
- jan
- jbrowse
- jet-pilot
- kchat
- kirimoto
- kiro-fhs
- kmeet
- krunker
- labymod-launcher
- lbry
- ledger-live-desktop
- left4gore-bin
- lens
- lightworks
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
- nordpass
- nosql-booster
- nosql-workbench
- notable
- notesnook
- notion-app-enhanced
- nuclear
- nxwitness-client
- olympus
- omnissa-horizon-client
- onlyoffice-desktopeditors
- osu-lazer-bin
- p3x-onenote
- paperlib
- parsify
- pdfstudio2021
- pdfstudio2022
- pdfstudio2023
- pdfstudio2024
- pdfstudioviewer
- pinokio
- plasticscm-client-complete
- plasticscm-client-core
- plasticscm-client-gui
- platformio (platformio-chrootenv)
- plex
- plex-htpc
- plexamp
- protonup-qt
- proxyman
- pureref
- qidi-slicer-bin
- qidi-studio
- vial
- vscodium-fhs

---

Error logs: `x86_64-linux`

ldtk
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
Archive:  /nix/store/pnb3a6lk6nglw2scwwx4gbbwv42cksqw-ubuntu-distribution.zip
  inflating: LDtk 1.5.3 installer.AppImage
bwrap: setting up uid map: Permission denied</pre>

msecli
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
bwrap: setting up uid map: Permission denied</pre>

tests.buildFHSEnv.liblzma
<pre>original ldd output is:
ldd: $warning: you do not have execution permission for `/nix/store/m2489bwz944s5ccqd142kyhxnkrqi8hy-libxml2.so.2.9.14-fetcher&#x27;
	linux-vdso.so.1 (0x00007ffff7fc2000)
	libicuuc.so.72 =&gt; not found
	libz.so.1 =&gt; not found
	liblzma.so.5 =&gt; not found
	libm.so.6 =&gt; /nix/store/fjkx1l5cnskzrqacf08z7i8z17256w0j-glibc-2.42-61/lib/libm.so.6 (0x00007ffff7d16000)
	libc.so.6 =&gt; /nix/store/fjkx1l5cnskzrqacf08z7i8z17256w0j-glibc-2.42-61/lib/libc.so.6 (0x00007ffff7a00000)
	/nix/store/fjkx1l5cnskzrqacf08z7i8z17256w0j-glibc-2.42-61/lib64/ld-linux-x86-64.so.2 (0x00007ffff7fc4000)
bwrap: setting up uid map: Permission denied</pre>

tests.buildFHSEnv.libtinfo
<pre>original ldd output is:
ldd: $warning: you do not have execution permission for `/nix/store/7hzvgxr2rgmxafrwiaans0h6w5pqdi4c-libedit.so.2.0.70-fetcher&#x27;
	linux-vdso.so.1 (0x00007ffff7fc2000)
	libtinfo.so.6 =&gt; not found
	libbsd.so.0 =&gt; not found
	libc.so.6 =&gt; /nix/store/fjkx1l5cnskzrqacf08z7i8z17256w0j-glibc-2.42-61/lib/libc.so.6 (0x00007ffff7c00000)
	/nix/store/fjkx1l5cnskzrqacf08z7i8z17256w0j-glibc-2.42-61/lib64/ld-linux-x86-64.so.2 (0x00007ffff7fc4000)
bwrap: setting up uid map: Permission denied</pre>

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- fspy

  :white_check_mark: 65 packages built:

- acli
- antigravity-fhs
- appimage-run
- arduino
- arduino-ci
- arduino-cli
- arduino-core
- bitcomet
- bolt-launcher
- bottles
- buckets
- caido-desktop
- cockroachdb
- code-cursor-fhs
- conda
- dbgate
- deskreen
- electron-fiddle
- envision
- esphome
- esphome.dist
- fflogs
- freelens-bin
- ftb-app
- gearlever
- hamrs
- hamrs-pro
- hover
- httpie-desktop
- hydralauncher
- immersed
- jetbrains-toolbox
- left4gore-bin
- lmstudio
- mochi
- mqttx
- notesnook
- p3x-onenote
- parsify
- pdfstudio2021
- pdfstudio2022
- pdfstudio2023
- pdfstudio2024
- pdfstudioviewer
- platformio (platformio-chrootenv)
- plex
- recaf-launcher
- requestly
- shticker-book-unwritten
- simplex-chat-desktop
- status-im
- teensyduino
- todoist-electron
- trezor-suite
- trucky
- vscode-fhs
- vscodium-fhs
- wechat
- wechat-uos
- wootility
- xlights
- xnconvert
- xnviewmp
- xunlei-uos
- zed-editor-fhs
