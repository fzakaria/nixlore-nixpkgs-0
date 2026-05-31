From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_10: 10.33.4 -> 10.34.0
Date: Sun, 31 May 2026 08:38:31 +0000
Message-ID: <525876.c4586194651@nixpkgs.nixlore.dev>
In-Reply-To: <525876@nixpkgs.nixlore.dev>
References: <525876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525876#issuecomment-4586194651
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 525876`
Commit: `3a6107a40db5e37ec16c5f1df0ac312a445b0dbd`

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- openclaw
- shiru
- stoat-desktop

  :x: 9 packages failed to build:

- documenso
- minitube
- python313Packages.gradio
- python313Packages.smolagents
- python313Packages.txtai
- python314Packages.gradio
- python314Packages.smolagents
- python314Packages.txtai
- rembg

  :white_check_mark: 229 packages built:

- adl
- agent-browser
- ani-cli
- apache-airflow
- apache-answer
- astro-language-server
- auto-editor
- bash-language-server
- bilibili-tui
- bluebubbles
- botamusique
- bumpp
- castero
- catt
- cc-switch
- cdxgen
- celluloid
- changelogen
- chiri
- cine
- clapper
- clapper-enhancers
- claude-code-router
- cliamp
- concurrently
- context7-mcp
- conventional-changelog-cli
- cplay-ng
- cspell
- ctx7
- curseradio
- delfin
- dep-scan
- discourse
- discourseAllPlugins
- dmlive
- dra-cla
- element-desktop
- element-web (element-web-unwrapped)
- en-croissant
- equicord
- fedistar
- ff2mpv
- ff2mpv-go
- filebrowser
- fmd-server
- froide
- froide-govplan
- gale
- gallery-dl
- ghostfolio
- gitbutler
- gitea
- gitlab-duo
- goaway
- gonic
- gophertube
- gpodder
- gtk-pipe-viewer
- haruna
- headplane
- home-assistant-custom-lovelace-modules.custom-sidebar
- home-assistant-custom-lovelace-modules.kiosk-mode
- home-assistant-matter-hub
- homebox
- homepage-dashboard
- homer
- hydrus
- hypnotix
- immich
- immich-cli
- invidtui
- jellyfin-mpv-shim
- jellyfin-tui
- jellytui
- jftui
- kdePackages.audiotube
- kdePackages.kalarm
- kdePackages.plasmatube
- kikoplay
- kilocode-cli
- klipperscreen
- kodiPackages.sendtokodi
- linkwarden
- linux-wallpaperengine
- liquidsoap
- lollypop
- mcporter
- mealie
- memento
- memos
- metacubexd
- mgrep
- mkchromecast
- modrinth-app
- modrinth-app-unwrapped
- monophony
- moodle-dl
- moonlight
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- motrix-next
- mov-cli
- mpc-qt
- mpv
- mpv-handler
- mpvScripts.mpv-playlistmanager
- mpvpaper
- n8n
- ni
- nrm
- openlist
- oxfmt
- oxlint
- paperless-ngx
- papra
- parabolic
- parrot
- pawn-appetit
- peertube
- persepolis
- photoqt
- picgo
- pinchflat
- pipe-viewer
- pipeline
- plex-mpv-shim
- pnpm_10
- pocket-id
- postcss
- previewqt
- prisma_6
- prisma_7
- project-graph
- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.django-filingcabinet
- python313Packages.gradio-client
- python313Packages.gradio-pdf
- python313Packages.mpv
- python313Packages.tubeup
- python313Packages.yark
- yt-dlp (python313Packages.yt-dlp)
- python313Packages.yt-dlp-ejs
- yt-dlp-light (python313Packages.yt-dlp-light)
- python314Packages.bgutil-ytdlp-pot-provider
- python314Packages.django-filingcabinet
- python314Packages.gradio-client
- python314Packages.gradio-pdf
- python314Packages.mpv
- python314Packages.tubeup
- python314Packages.yark
- python314Packages.yt-dlp
- python314Packages.yt-dlp-ejs
- python314Packages.yt-dlp-light
- qimgv
- qtgreet
- quantframe
- radiance-vj
- radio-cli
- radioboat
- readest
- renovate
- rolldown
- rsshub
- satisfactorymodmanager
- scdl
- seerr
- session-desktop
- sftool-gui
- sharedown
- sharkey
- shira
- shoko-webui
- shopify-cli
- simple-live-app
- siyuan
- skills
- slidev-cli
- somafm-cli
- sparkle
- spotdl
- spotiflac
- stremio-linux-shell
- sub-store
- sub-store-frontend
- subtitleedit
- svelte-check
- svelte-language-server
- svp
- switchfin
- szurubooru.server
- tabularis
- tartube-yt-dlp
- tests.home-assistant-components.media_extractor
- tests.pnpm.pnpm-empty-lockfile
- tomato-c
- tsx
- tuba
- turborepo-remote-cache
- typespec
- umami
- varia
- vencord
- vencord-web-extension
- vidcutter
- video-downloader
- vitejs
- vrcvideocacher
- vscode-extensions.eamodio.gitlens
- vscode-extensions.oxc.oxc-vscode
- vscode-extensions.rooveterinaryinc.roo-cline
- vue-language-server
- weaver
- webcord-vencord
- webeep-sync
- woodpecker-server
- wrangler
- wtwitch
- yewtube
- youtube-tui
- ytcc
- ytdl-sub
- ytdownloader
- ytfzf
- ytmdl
- ytui-music
- zammad
- zashboard
- zenn-cli
- zipline

---

Error logs: `x86_64-linux`

documenso
<pre>npm error gyp ERR! cwd /build/source/node_modules/canvas
npm error gyp ERR! node -v v24.15.0
npm error gyp ERR! node-gyp -v v12.2.0
npm error gyp ERR! $npm_package_name canvas
npm error gyp ERR! $npm_package_version 2.11.2
npm error gyp ERR! not ok
npm error node-pre-gyp ERR! build error
npm error node-pre-gyp ERR! stack Error: Failed to execute &#x27;/nix/store/q1r7qkrnbhakljr4j228v2yi2874jkl9-nodejs-slim-24.15.0/bin/node /nix/store/mm1a1wnphf568znv8jsz1gf4476yjhzm-nodejs-slim-24.15.0-npm/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js build --fallback-to-build --update-binary --module=/build/source/node_modules/canvas/build/Release/canvas.node --module_name=canvas --module_path=/build/source/node_modules/canvas/build/Release --napi_version=10 --node_abi_napi=napi --napi_build_version=0 --node_napi_label=node-v137&#x27; (1)
npm error node-pre-gyp ERR! stack     at ChildProcess.&lt;anonymous&gt; (/build/source/node_modules/@mapbox/node-pre-gyp/lib/util/compile.js:89:23)
npm error node-pre-gyp ERR! stack     at ChildProcess.emit (node:events:509:28)
npm error node-pre-gyp ERR! stack     at maybeClose (node:internal/child_process:1124:16)
npm error node-pre-gyp ERR! stack     at ChildProcess._handle.onexit (node:internal/child_process:306:5)
npm error node-pre-gyp ERR! System Linux 7.0.3-zen1
npm error node-pre-gyp ERR! command &quot;/nix/store/q1r7qkrnbhakljr4j228v2yi2874jkl9-nodejs-slim-24.15.0/bin/node&quot; &quot;/build/source/node_modules/.bin/node-pre-gyp&quot; &quot;install&quot; &quot;--fallback-to-build&quot; &quot;--update-binary&quot;
npm error node-pre-gyp ERR! cwd /build/source/node_modules/canvas
npm error node-pre-gyp ERR! node -v v24.15.0
npm error node-pre-gyp ERR! node-pre-gyp -v v1.0.11
npm error node-pre-gyp ERR! not ok
npm error Log files were not written due to an error writing to the directory: /nix/store/m4d0hckndwadljinshlbzmbfcbz8xcmg-documenso-1.12.6-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal</pre>

minitube
<pre>                 from src/downloadmanager.h:24,
                 from src/downloadmanager.cpp:21:
/nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtGui/qguiapplication.h:161:89: note: declared here
  161 |     QT_DEPRECATED_VERSION_X_6_0(&quot;Handle QEvent::ApplicationPaletteChange instead&quot;) void paletteChanged(const QPalette &amp;pal);
      |                                                                                         ^~~~~~~~~~~~~~
lib/qt-reusable-widgets/iconutils.h: In static member function &#x27;static void IconUtils::setIcon(T*, const char*)&#x27;:
lib/qt-reusable-widgets/iconutils.h:23:46: warning: &#x27;void QGuiApplication::paletteChanged(const QPalette&amp;)&#x27; is deprecated: Handle QEvent::ApplicationPaletteChange instead [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
   23 |         obj-&gt;connect(qApp, &amp;QGuiApplication::paletteChanged, obj, setObjIcon);
      |                                              ^~~~~~~~~~~~~~
/nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtGui/qguiapplication.h:161:89: note: declared here
  161 |     QT_DEPRECATED_VERSION_X_6_0(&quot;Handle QEvent::ApplicationPaletteChange instead&quot;) void paletteChanged(const QPalette &amp;pal);
      |                                                                                         ^~~~~~~~~~~~~~
src/downloadview.cpp: In member function &#x27;virtual void DownloadView::showEvent(QShowEvent*)&#x27;:
src/downloadview.cpp:68:42: warning: unused parameter &#x27;event&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-parameter-Wunused-parameter8;;]
   68 | void DownloadView::showEvent(QShowEvent *event) {
      |                              ~~~~~~~~~~~~^~~~~
src/downloadview.cpp: In member function &#x27;virtual void DownloadView::hideEvent(QHideEvent*)&#x27;:
src/downloadview.cpp:75:42: warning: unused parameter &#x27;event&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-parameter-Wunused-parameter8;;]
   75 | void DownloadView::hideEvent(QHideEvent *event) {
      |                              ~~~~~~~~~~~~^~~~~</pre>

python313Packages.gradio
<pre>  /build/source/test/test_mcp.py:286: PytestUnknownMarkWarning: Unknown pytest.mark.serial - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.serial

test/test_mcp.py:346
  /build/source/test/test_mcp.py:346: PytestUnknownMarkWarning: Unknown pytest.mark.serial - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.serial

test/test_mcp.py:392
  /build/source/test/test_mcp.py:392: PytestUnknownMarkWarning: Unknown pytest.mark.serial - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.serial

test/test_theme_sharing.py:420
  /build/source/test/test_theme_sharing.py:420: PytestUnknownMarkWarning: Unknown pytest.mark.serial - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.serial

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/components/test_plot.py::TestPlot::test_static - ModuleNotFoundError: No module named &#x27;matplotlib&#x27;
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
========== 1 failed, 202 passed, 159 deselected, 13 warnings in 7.44s ==========</pre>

python314Packages.gradio
<pre>  /build/source/test/test_mcp.py:286: PytestUnknownMarkWarning: Unknown pytest.mark.serial - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.serial

test/test_mcp.py:346
  /build/source/test/test_mcp.py:346: PytestUnknownMarkWarning: Unknown pytest.mark.serial - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.serial

test/test_mcp.py:392
  /build/source/test/test_mcp.py:392: PytestUnknownMarkWarning: Unknown pytest.mark.serial - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.serial

test/test_theme_sharing.py:420
  /build/source/test/test_theme_sharing.py:420: PytestUnknownMarkWarning: Unknown pytest.mark.serial - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.serial

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/components/test_plot.py::TestPlot::test_static - ModuleNotFoundError: No module named &#x27;matplotlib&#x27;
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
========== 1 failed, 202 passed, 159 deselected, 13 warnings in 6.94s ==========</pre>
