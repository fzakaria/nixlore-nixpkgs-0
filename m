From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pv: 1.10.1 -> 1.10.2
Date: Sun, 30 Nov 2025 23:12:41 +0000
Message-ID: <466234.c3593793896@nixpkgs.nixlore.dev>
In-Reply-To: <466234@nixpkgs.nixlore.dev>
References: <466234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466234#issuecomment-3593793896
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re-running `nixpkgs-review`, krunker does build now 👍 the remaining failures (`ankama-launcher`, `hamrs-pro`, `heptabase`, `swh` & co) are broken on master.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 466234`
Commit: `6012d3b7ff612d0f55de9f14791db387bf378144`

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- appimage-run-tests

  :x: 6 packages failed to build:

- ankama-launcher
- hamrs-pro
- heptabase
- python313Packages.swh-export
- python313Packages.swh-export.dist
- swh

  :white_check_mark: 159 packages built:

- LycheeSlicer
- altair
- altus
- appimage-run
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
- bootstrap-studio
- buckets
- buttercup-desktop
- cables
- caido
- capacities
- caprine-bin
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
- cura-appimage
- davinci-resolve
- davinci-resolve-studio
- dbgate
- deskreen
- dopamine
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
- hamsket
- handheld-daemon-ui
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
- kmeet
- krunker
- labymod-launcher
- lbry
- ldtk
- ledger-live-desktop
- lens
- listen1
- lmath
- lmstudio
- losslesscut-bin
- lunar-client
- lunatask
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
- nixpkgs-manual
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
- plexamp
- protonup-qt
- proxyman
- pureref
- pv
- python312Packages.swh-export
- python312Packages.swh-export.dist
- qidi-slicer-bin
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
- rshim-user-space
- saleae-logic-2
- sanoid
- simplex-chat-desktop
- sleek-todo
- snipaste
- sonixd
- sozi
- ssb-patchwork
- starc
- status-im
- steam-rom-manager
- sunsama
- sylk
- timeular
- todoist-electron
- trezor-suite
- tusk
- tutanota-desktop
- uhk-agent
- uhk-udev-rules
- upscayl
- via
- vial
- volanta
- wechat
- wootility
- wowup-cf
- xlights
- xnconvert
- xnviewmp
- zecwallet-lite
- zettlr
- zoho-mail-desktop
