From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm_*: various updates
Date: Sun, 04 Oct 2026 17:31:41 +0000
Message-ID: <569968.c5982601713@nixpkgs.nixlore.dev>
In-Reply-To: <569968@nixpkgs.nixlore.dev>
References: <569968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569968#issuecomment-5982601713
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 569968 --additional-package pnpm.tests --additional-package pnpm_11.tests --additional-package pnpm_10.tests`
Commit: `b92afec71b92dbb5935616615e9983a2a4087697`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- deltachat-tauri

  ⏩ 2 packages blacklisted:

- tests.writers.bin.js
- tests.writers.simple.js

  ❌ 6 packages failed to build:

- dorion
- minitube
- n8n
- misskey
- project-graph
- readest

  ✅ 4 tests built:

- pnpm.tests.pnpm.pnpm-fixup-state-db (pnpm_10.tests.pnpm.pnpm-fixup-state-db, pnpm_11.tests.pnpm.pnpm-fixup-state-db)
- pnpm.tests.version
- pnpm_10.tests.version
- pnpm_11.tests.version

  ✅ 420 packages built:

- agent-browser
- bumpp
- bluesky-pds
- astro-language-server
- bat-extras.prettybat
- cdktn-cli
- cdxgen
- autobrr
- changelogen
- bichon
- autoprefixer
- backrest
- akkoma-fe
- ansible-language-server
- artalk
- apache-answer
- claude-code-router
- concurrently
- context7-mcp
- authelia
- conventional-changelog-cli
- cspell
- codex-security
- ctx7
- catt
- delfin
- deltachat-desktop
- dep-scan
- discourse
- clapper
- aonsoku
- documenso
- dokieli
- dmlive
- dra-cla
- discourseAllPlugins
- element-call
- element-web (element-web-unwrapped)
- emerald-legacy-launcher-unwrapped
- emmet-language-server
- en-croissant
- castero
- equicord
- etherpad-lite
- fedistar
- bash-language-server
- feishin-web
- element-desktop
- ff2mpv-go
- filebrowser
- firecrawl-cli
- feishin
- firecrawl-mcp
- firezone-server (firezone-server-domain)
- firezone-server-api
- firezone-server-web
- flood
- fmd-server
- folo
- freetube
- firezone-gui-client
- cc-switch
- gale
- chiri
- ghost-cli
- ghostfolio
- git-bug
- celluloid
- gitea
- annot
- goaway
- gallery-dl
- gitify
- gophertube
- gitbutler
- deadlock-mod-manager
- apache-airflow
- gui-for-singbox
- ani-cli
- headplane
- gpodder
- hister
- home-assistant-custom-lovelace-modules.atomic-calendar-revive
- home-assistant-custom-lovelace-modules.custom-sidebar
- home-assistant-custom-lovelace-modules.kiosk-mode
- home-assistant-custom-lovelace-modules.lovelace-expander-card
- home-assistant-custom-lovelace-modules.weather-forecast-card
- home-assistant-matter-hub
- homebox
- goose-desktop
- homepage-dashboard
- clash-verge-rev
- hydrus
- clapper-enhancers
- image_optim
- gonic
- immich-cli
- invidtui
- gtk-pipe-viewer
- bookorbit
- homer
- inngest
- it-tools
- jellyfin-tui
- jftui
- iocsearcher
- cliamp
- jxscout
- katex
- jellyfin-mpv-shim
- iptvnator
- jellytui
- kftray
- cine
- bilibili-tui
- kodiPackages.sendtokodi
- emerald-legacy-launcher
- kulala-fmt
- lemmy-ui
- karakeep
- lessc
- linux-wallpaperengine
- kdePackages.plasmatube
- auto-editor
- linkwarden
- hypnotix
- lollypop
- kopuz
- matrix-authentication-service
- matrix-hookshot
- mcporter
- losange
- memento
- metacubexd
- froide-govplan
- meshtastic-web
- memos
- microsoft-rush
- mgrep
- mo-viewer
- froide
- marktext
- monophony
- kdePackages.audiotube
- moonfire-nvr
- moodle-dl
- moonlight
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- mpc-qt
- mpv
- mpv-handler
- mpvScripts.mpv-playlistmanager
- legcord
- mpvpaper
- modrinth-app
- n8n-nodes-evolution-api
- netbird-ui
- modrinth-app-unwrapped
- mov-cli
- nezha-theme-user
- nezha
- kikoplay
- ni
- nixpkgs-openjdk-updater
- motrix-next
- nrm
- mkchromecast
- openspec
- opentofu-mcp-server
- openlist
- openbao
- overlayed
- oxfmt
- oxlint
- obsidian-headless
- parrot
- parabolic
- parca
- klipperscreen
- pgrok
- pawn-appetit
- curseradio
- photoqt
- papra
- pinchflat
- piped
- pitchfork
- plex-mpv-shim
- pipe-viewer
- persepolis
- pnpm (pnpm_12)
- tests.pnpm.opencloud.web (pnpm.tests.pnpm.opencloud.web)
- tests.pnpm.opencloud.idp-web (pnpm.tests.pnpm.opencloud.idp-web)
- murmure
- pipeline
- tests.pnpm.pnpm-empty-lockfile (pnpm.tests.pnpm.pnpm-empty-lockfile)
- pnpm_10
- mealie
- tests.pnpm.pnpm_12_v4 (pnpm.tests.pnpm.pnpm_12_v4)
- tests.pnpm.pnpm-workspaces.legacy (pnpm.tests.pnpm.pnpm-workspaces.legacy)
- tests.pnpm.pnpm_11_v4 (pnpm.tests.pnpm.pnpm_11_v4)
- tests.pnpm.pnpm-workspaces.structured (pnpm.tests.pnpm.pnpm-workspaces.structured)
- pnpm_11
- aurral
- cplay-ng
- liquidsoap
- pocket-id
- prettier-plugin-tailwindcss
- postcss
- prisma_6
- pear-desktop
- picgo
- prisma_7
- prometheus
- peertube
- pyright
- prettier
- porn-vault
- ff2mpv
- previewqt
- podman-desktop
- python313Packages.nexusrpc
- python313Packages.iocsearcher
- haruna
- obliteratus
- python313Packages.docx2python
- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.temporalio
- python313Packages.spdx-python-model
- python313Packages.trailbase
- python313Packages.gradio-pdf
- python313Packages.types-lxml
- python313Packages.tubeup
- python313Packages.yark
- python313Packages.yt-dlp
- python313Packages.yt-dlp-ejs
- python313Packages.yt-dlp-light
- python313Packages.beets-ytimport
- python314Packages.bgutil-ytdlp-pot-provider
- python313Packages.hf-gradio
- python313Packages.shacl2code
- immich
- heroic-unwrapped
- python313Packages.gradio-client
- python314Packages.docx2python
- python314Packages.hf-gradio
- heroic
- python314Packages.iocsearcher
- bluebubbles
- python314Packages.nexusrpc
- python314Packages.gradio-client
- python314Packages.gradio-pdf
- python314Packages.shacl2code
- python314Packages.beets-ytimport
- python314Packages.temporalio
- python314Packages.tubeup
- python313Packages.mpv
- python314Packages.trailbase
- python314Packages.mpv
- python314Packages.yark
- python314Packages.yt-dlp
- python314Packages.yt-dlp-ejs
- python314Packages.yt-dlp-light
- python314Packages.types-lxml
- qtgreet
- python314Packages.spdx-python-model
- qui
- python313Packages.django-filingcabinet
- radio-cli
- radioboat
- remark42
- quantframe
- renovate
- rmfakecloud
- rolldown
- rquickshare
- python314Packages.django-filingcabinet
- rsshub
- sable (sable-unwrapped)
- rustfs
- satisfactorymodmanager
- scdl
- radiance-vj
- seerr
- serve
- sftool-gui
- qimgv
- shadcn
- sbom-cve-check
- shelter
- shira
- shoko-webui
- shopify-cli
- sharedown
- music-assistant
- shiru
- sing-box-dashboard
- siyuan
- sketchybar-app-font
- skills
- session-desktop
- somafm-cli
- slidev-cli
- sone
- splayer-next
- python313Packages.smolagents
- sparkle
- spotiflac
- stremio-linux-shell
- stoat-desktop
- python313Packages.perplexityai
- python313Packages.gradio
- stylelint-lsp
- sub-store-frontend
- sub-store
- svelte-check
- svelte-language-server
- switchfin
- svgo
- python314Packages.gradio
- python313Packages.viser
- tabby-agent
- syncyomi
- styx
- tailwindcss-language-server
- szurubooru.server
- svp
- tabularis
- taler-challenger
- signal-desktop
- python313Packages.mjviser
- taler-wallet-core
- taler-merchant
- taze
- taler-mdb
- taler-sync
- spotdl
- teleport_17
- tartube-yt-dlp
- texlyre
- teleport (teleport_18)
- textlint
- tinyauth
- tomato-c
- tdarr-server
- trailbase
- slimevr
- tsx
- t3code
- tranquil-pds-frontend
- turborepo-remote-cache
- ttnn-visualizer
- varia
- vencord
- umami
- typespec
- tuba
- vencord-web-extension
- video-downloader
- tdarr
- tinymediamanager
- python313Packages.txtai
- twemoji-color-font-src
- vidcutter
- python314Packages.viser
- vscode-extensions.ms-python.vscode-pylance
- vscode-extensions.eamodio.gitlens
- vivliostyle
- vscode-extensions.rooveterinaryinc.roo-cline
- vue-language-server
- vtsls
- wealthfolio
- vscode-extensions.oxc.oxc-vscode
- waypaper-engine
- python314Packages.smolagents
- tdarr-node
- wealthfolio-server
- woodpecker-server
- webcord-vencord
- wtwitch
- voicevox
- weaver
- yoinks
- wrangler
- yt-dlp
- yt-dlp-light
- yewtube
- youtube-tui
- ytcc
- ytdownloader
- vrcvideocacher
- ytdl-sub
- ytui-music
- vikunja
- python314Packages.perplexityai
- your_spotify
- zashboard
- ytmdl
- vesktop
- zenn-cli
- zigbee2mqtt
- zulip
- vikunja-desktop
- ytfzf
- zipline
- vimPlugins.nvim-vtsls
- simple-live-app
- rembg
- webeep-sync
- python314Packages.langchain-perplexity
- python313Packages.optuna-dashboard
- zammad
- python314Packages.txtai
- tests.home-assistant-components.media_extractor
- wox
- python313Packages.langchain-perplexity
- esphome-device-builder
- textlint-rule-preset-ai-words-ja
- kdePackages.kalarm
- paperless-ngx

---

Error logs: `x86_64-linux`

minitube
<pre>                 from /nix/store/6qkfgq14vwp19v69ciwdrac5yjcrj5qn-qtbase-6.11.2/include/QtGui/qabstracttextdocumentlayout.h:9,
                 from /nix/store/6qkfgq14vwp19v69ciwdrac5yjcrj5qn-qtbase-6.11.2/include/QtGui/QtGui:6,
                 from /nix/store/6qkfgq14vwp19v69ciwdrac5yjcrj5qn-qtbase-6.11.2/include/QtWidgets/QtWidgetsDepends:4,
                 from /nix/store/6qkfgq14vwp19v69ciwdrac5yjcrj5qn-qtbase-6.11.2/include/QtWidgets/QtWidgets:3,
                 from src/subscriptionimportview.h:4,
                 from src/subscriptionimportview.cpp:1:
/nix/store/6qkfgq14vwp19v69ciwdrac5yjcrj5qn-qtbase-6.11.2/include/QtGui/qguiapplication.h:161:89: note: declared here
  161 |     QT_DEPRECATED_VERSION_X_6_0(&quot;Handle QEvent::ApplicationPaletteChange instead&quot;) void paletteChanged(const QPalette &amp;pal);
      |                                                                                         ^~~~~~~~~~~~~~
lib/qt-reusable-widgets/iconutils.h: In static member function &#x27;static void IconUtils::setIcon(T*, const char*)&#x27;:
lib/qt-reusable-widgets/iconutils.h:23:46: warning: &#x27;void QGuiApplication::paletteChanged(const QPalette&amp;)&#x27; is deprecated: Handle QEvent::ApplicationPaletteChange instead [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
   23 |         obj-&gt;connect(qApp, &amp;QGuiApplication::paletteChanged, obj, setObjIcon);
      |                                              ^~~~~~~~~~~~~~
/nix/store/6qkfgq14vwp19v69ciwdrac5yjcrj5qn-qtbase-6.11.2/include/QtGui/qguiapplication.h:161:89: note: declared here
  161 |     QT_DEPRECATED_VERSION_X_6_0(&quot;Handle QEvent::ApplicationPaletteChange instead&quot;) void paletteChanged(const QPalette &amp;pal);
      |                                                                                         ^~~~~~~~~~~~~~
src/subscriptionimportview.cpp: In member function &#x27;virtual void SubscriptionImportView::showEvent(QShowEvent*)&#x27;:
src/subscriptionimportview.cpp:100:52: warning: unused parameter &#x27;event&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wno-unused-parameter-Wunused-parameter8;;]
  100 | void SubscriptionImportView::showEvent(QShowEvent *event) {}
      |                                        ~~~~~~~~~~~~^~~~~</pre>

misskey
<pre>node_modules/.pnpm/@vue+language-core@2.2.12_typescript@5.9.3/node_modules/@vue/language-core/node_modules/.bin/tsserver: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/10dxp0qxqxxsyiljrh2kp0xqhz6arhcx-bash-5.3p15/bin/sh&quot;
node_modules/.pnpm/oxc-walker@1.0.0_oxc-parser@0.127.0_rolldown@1.1.0/node_modules/oxc-walker/node_modules/.bin/rolldown: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/10dxp0qxqxxsyiljrh2kp0xqhz6arhcx-bash-5.3p15/bin/sh&quot;
node_modules/.pnpm/typeorm@1.0.0_ioredis@5.11.1_supports-color@10.2.2__pg@8.21.0_supports-color@10.2.2/node_modules/typeorm/cli-ts-node-esm.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/gxq2cd70i077rah1d4hkzc1lpq8q4pv8-nodejs-24.21.0/bin/node&quot;
node_modules/.pnpm/typeorm@1.0.0_ioredis@5.11.1_supports-color@10.2.2__pg@8.21.0_supports-color@10.2.2/node_modules/typeorm/cli.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/gxq2cd70i077rah1d4hkzc1lpq8q4pv8-nodejs-24.21.0/bin/node&quot;
node_modules/.pnpm/typeorm@1.0.0_ioredis@5.11.1_supports-color@10.2.2__pg@8.21.0_supports-color@10.2.2/node_modules/typeorm/cli-ts-node-commonjs.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/gxq2cd70i077rah1d4hkzc1lpq8q4pv8-nodejs-24.21.0/bin/node&quot;
node_modules/.pnpm/unplugin@2.3.11/node_modules/unplugin/node_modules/.bin/acorn: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/10dxp0qxqxxsyiljrh2kp0xqhz6arhcx-bash-5.3p15/bin/sh&quot;
node_modules/.pnpm/vue-demi@0.14.10_vue@3.5.35_typescript@5.9.3_/node_modules/vue-demi/bin/vue-demi-switch.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/gxq2cd70i077rah1d4hkzc1lpq8q4pv8-nodejs-24.21.0/bin/node&quot;
node_modules/.pnpm/vue-demi@0.14.10_vue@3.5.35_typescript@5.9.3_/node_modules/vue-demi/bin/vue-demi-fix.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/gxq2cd70i077rah1d4hkzc1lpq8q4pv8-nodejs-24.21.0/bin/node&quot;
node_modules/.pnpm/mkdirp@1.0.4/node_modules/mkdirp/bin/cmd.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/gxq2cd70i077rah1d4hkzc1lpq8q4pv8-nodejs-24.21.0/bin/node&quot;
node_modules/.pnpm/update-browserslist-db@1.2.3_browserslist@4.28.2/node_modules/update-browserslist-db/node_modules/.bin/browserslist: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/10dxp0qxqxxsyiljrh2kp0xqhz6arhcx-bash-5.3p15/bin/sh&quot;
node_modules/.pnpm/update-browserslist-db@1.2.3_browserslist@4.28.2/node_modules/update-browserslist-db/cli.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/gxq2cd70i077rah1d4hkzc1lpq8q4pv8-nodejs-24.21.0/bin/node&quot;
node_modules/.pnpm/which@1.3.1/node_modules/which/bin/which: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/gxq2cd70i077rah1d4hkzc1lpq8q4pv8-nodejs-24.21.0/bin/node&quot;
Finished pnpmConfigHook
configurePhase completed in 3 minutes 16 seconds
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
[WARN] The &quot;pnpm&quot; field in package.json is no longer read by pnpm. The following keys were ignored: &quot;pnpm.packageExtensions&quot;. See https://pnpm.io/settings for the new home of each setting.
[ERR_PNPM_VERIFY_DEPS_BEFORE_RUN] Your node_modules are out of sync with your lockfile, and installing would drop &quot;pnpm.packageExtensions&quot; from the lockfile, because the &quot;pnpm&quot; field in package.json is no longer read by pnpm

Move these settings to pnpm-workspace.yaml (see https://pnpm.io/settings), then run &quot;pnpm install&quot;.</pre>

project-graph
<pre>Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Executing tauriInstallHook
Finished tauriInstallHook
Running phase: tauriFixupHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;tauriFixupHook&quot; }
Executing tauriFixupHook
Running phase: gappsWrapperArgsHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;gappsWrapperArgsHook&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
Wrapping program &#x27;/nix/store/974d42s4hinbqcn92i1lqp8c4c8jfawm-project-graph-3.0.8/bin/project-graph&#x27;
&lt;stdin&gt;: In function &#x27;main&#x27;:
&lt;stdin&gt;:72:6: error: #error --prefix XDG_DATA_DIRS would introduce an empty PATH-like segment (empty, or a leading/trailing/doubled `:`). This is interpreted as &quot;search the current directory&quot; by shells, execvp() and the dynamic linker, see https:</pre>

readest
<pre>├ ○ /player
├ ○ /reader
├ ○ /s
├ ○ /send
├ ○ /updater
├ ○ /user
└ ○ /user/subscription/success

Route (pages)
┌   /_app
└ ○ /reader/[ids] (9196 ms)

○  (Static)  prerendered as static content

/build/source/apps/readest-app/src-tauri /build/source/apps/readest-app
cargo-tauri.hook cargoFlags: -j 6 --target x86_64-unknown-linux-gnu --offline --profile release
cargo-tauri.hook tauriFlags: --bundles deb --target x86_64-unknown-linux-gnu
        Info Looking up installed tauri packages to check mismatched versions...
       Error Found version mismatched Tauri packages. Make sure the NPM package and Rust crate versions are on the same major/minor releases:
tauri (v2.11.5) : @tauri-apps/api (v2.10.1)</pre>
