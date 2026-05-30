From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pnpm_10: 10.34.0 -> 10.34.4
Date: Sat, 30 May 2026 09:12:03 +0000
Message-ID: <525381.c4582376881@nixpkgs.nixlore.dev>
In-Reply-To: <525381@nixpkgs.nixlore.dev>
References: <525381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525381#issuecomment-4582376881
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 525381`
Commit: `d56889a79d7d3f38b766adcc6baaf657f2b30e9e`

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- openclaw
- shiru
- stoat-desktop

  :x: 13 packages failed to build:

- documenso
- minitube
- n8n
- python313Packages.gradio
- python313Packages.smolagents
- python313Packages.txtai
- python314Packages.gradio
- python314Packages.smolagents
- python314Packages.txtai
- rembg
- session-desktop
- sharkey
- vue-language-server

  :white_check_mark: 224 packages built:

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
- sftool-gui
- sharedown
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
<pre>src/downloadlistview.cpp: In member function &#x27;bool DownloadListView::isHoveringPlayIcon(QMouseEvent*)&#x27;:
src/downloadlistview.cpp:77:27: warning: &#x27;int QMouseEvent::x() const&#x27; is deprecated: Use position() [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
   77 |     const int x = event-&gt;x() - itemRect.x() - buttonRect.x();
      |                   ~~~~~~~~^~
In file included from /nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtGui/qtextlayout.h:7,
                 from /nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtGui/qabstracttextdocumentlayout.h:9,
                 from /nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtGui/QtGui:6,
                 from /nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtWidgets/QtWidgetsDepends:4,
                 from /nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtWidgets/QtWidgets:3,
                 from src/downloadlistview.h:24,
                 from src/downloadlistview.cpp:21:
/nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtGui/qevent.h:227:16: note: declared here
  227 |     inline int x() const { return qRound(position().x()); }
      |                ^
src/downloadlistview.cpp:78:27: warning: &#x27;int QMouseEvent::y() const&#x27; is deprecated: Use position() [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
   78 |     const int y = event-&gt;y() - itemRect.y() - buttonRect.y();
      |                   ~~~~~~~~^~
/nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtGui/qevent.h:229:16: note: declared here
  229 |     inline int y() const { return qRound(position().y()); }
      |                ^</pre>

n8n
<pre>@storybook/addon-themes=^10.1.11
@storybook/addon-vitest=^10.1.11
@storybook/vue3-vite=^10.1.11
eslint-plugin-storybook=^10.1.11
storybook=^10.1.11

 ERR_PNPM_MISSING_TARBALL_INTEGRITY  Cannot install package &quot;xlsx@https://cdn.sheetjs.com/xlsx-0.20.2/xlsx-0.20.2.tgz&quot;: its lockfile entry has no &quot;integrity&quot; field, so pnpm cannot verify the downloaded tarball.

The lockfile may be corrupted or have been tampered with. Restore it from a trusted source, or delete it and re-run installation without --frozen-lockfile to regenerate.

ERROR: pnpm failed to install dependencies

If you see ERR_PNPM_NO_OFFLINE_TARBALL above this, follow these to fix the issue:
1. Set pnpmDeps.hash to &quot;&quot; (empty string)
2. Build the derivation and wait for it to fail with a hash mismatch
3. Copy the &#x27;got: sha256-&#x27; value back into the pnpmDeps.hash field

If you see ERR_PNPM_LOCKFILE_CONFIG_MISMATCH above this, try changing the pnpm version
Found &#x27;pnpm&#x27; with version &#x27;10.34.1&#x27;
</pre>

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
========== 1 failed, 202 passed, 159 deselected, 13 warnings in 6.30s ==========</pre>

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
========== 1 failed, 202 passed, 159 deselected, 13 warnings in 5.90s ==========</pre>

session-desktop
<pre>Progress: resolved 1254, reused 942, downloaded 0, added 0
Progress: resolved 1254, reused 1127, downloaded 0, added 0
Progress: resolved 1254, reused 1244, downloaded 0, added 0
Progress: resolved 1254, reused 1253, downloaded 0, added 0
Progress: resolved 1254, reused 1254, downloaded 0, added 0
 ERR_PNPM_MISSING_TARBALL_INTEGRITY  Cannot install package &quot;@emoji-mart/data@https://github.com/session-foundation/session-emoji-mart/releases/download/v5.6.0/emoji-mart-data-v1.2.1.tgz&quot;: its lockfile entry has no &quot;integrity&quot; field, so pnpm cannot verify the downloaded tarball.

The lockfile may be corrupted or have been tampered with. Restore it from a trusted source, or delete it and re-run installation without --frozen-lockfile to regenerate.
Progress: resolved 1254, reused 1254, downloaded 0, added 0

ERROR: pnpm failed to install dependencies

If you see ERR_PNPM_NO_OFFLINE_TARBALL above this, follow these to fix the issue:
1. Set pnpmDeps.hash to &quot;&quot; (empty string)
2. Build the derivation and wait for it to fail with a hash mismatch
3. Copy the &#x27;got: sha256-&#x27; value back into the pnpmDeps.hash field

If you see ERR_PNPM_LOCKFILE_CONFIG_MISMATCH above this, try changing the pnpm version
Found &#x27;pnpm&#x27; with version &#x27;10.34.1&#x27;
</pre>

sharkey
<pre>Progress: resolved 2189, reused 0, downloaded 0, added 0
Progress: resolved 2189, reused 525, downloaded 0, added 0
Progress: resolved 2189, reused 962, downloaded 0, added 0
Progress: resolved 2189, reused 1597, downloaded 0, added 0
Progress: resolved 2189, reused 2166, downloaded 0, added 0
 ERR_PNPM_MISSING_TARBALL_INTEGRITY  Cannot install package &quot;@aiscript-dev/aiscript-languageserver@https://github.com/aiscript-dev/aiscript-languageserver/releases/download/0.1.6/aiscript-dev-aiscript-languageserver-0.1.6.tgz&quot;: its lockfile entry has no &quot;integrity&quot; field, so pnpm cannot verify the downloaded tarball.

The lockfile may be corrupted or have been tampered with. Restore it from a trusted source, or delete it and re-run installation without --frozen-lockfile to regenerate.
Progress: resolved 2189, reused 2166, downloaded 0, added 0

ERROR: pnpm failed to install dependencies

If you see ERR_PNPM_NO_OFFLINE_TARBALL above this, follow these to fix the issue:
1. Set pnpmDeps.hash to &quot;&quot; (empty string)
2. Build the derivation and wait for it to fail with a hash mismatch
3. Copy the &#x27;got: sha256-&#x27; value back into the pnpmDeps.hash field

If you see ERR_PNPM_LOCKFILE_CONFIG_MISMATCH above this, try changing the pnpm version
Found &#x27;pnpm&#x27; with version &#x27;10.34.1&#x27;
</pre>

vue-language-server
<pre>Progress: resolved 241, reused 10, downloaded 0, added 0
Progress: resolved 241, reused 97, downloaded 0, added 0
Progress: resolved 241, reused 158, downloaded 0, added 0
Progress: resolved 241, reused 235, downloaded 0, added 0
Progress: resolved 241, reused 237, downloaded 0, added 0
 ERR_PNPM_MISSING_TARBALL_INTEGRITY  Cannot install package &quot;vue@https://pkg.pr.new/vue@e1bc0eb02e22bc0c236e1471c11d96a368764b72(typescript@6.0.3)&quot;: its lockfile entry has no &quot;integrity&quot; field, so pnpm cannot verify the downloaded tarball.

The lockfile may be corrupted or have been tampered with. Restore it from a trusted source, or delete it and re-run installation without --frozen-lockfile to regenerate.
Progress: resolved 241, reused 237, downloaded 0, added 0

ERROR: pnpm failed to install dependencies

If you see ERR_PNPM_NO_OFFLINE_TARBALL above this, follow these to fix the issue:
1. Set pnpmDeps.hash to &quot;&quot; (empty string)
2. Build the derivation and wait for it to fail with a hash mismatch
3. Copy the &#x27;got: sha256-&#x27; value back into the pnpmDeps.hash field

If you see ERR_PNPM_LOCKFILE_CONFIG_MISMATCH above this, try changing the pnpm version
Found &#x27;pnpm&#x27; with version &#x27;10.34.1&#x27;
</pre>
