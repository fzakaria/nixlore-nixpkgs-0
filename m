From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frei0r: 2.5.1 -> 3.1.3, gavl: init at 2.0.1
Date: Thu, 28 May 2026 09:50:23 +0000
Message-ID: <523055.c4562782646@nixpkgs.nixlore.dev>
In-Reply-To: <523055@nixpkgs.nixlore.dev>
References: <523055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523055#issuecomment-4562782646
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `fe8b62c4c05500723d359de1d00f29ad0bca0c72`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- python313Packages.shazamio
- python313Packages.shazamio.dist
- shaq
- shaq.dist

  :x: 14 packages failed to build:

- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python314Packages.gradio
- python314Packages.gradio.dist
- python314Packages.smolagents
- python314Packages.smolagents.dist
- python314Packages.txtai
- python314Packages.txtai.dist
- rembg
- rembg.dist

  :white_check_mark: 194 packages built:

- aider-chat
- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-bedrock
- aider-chat-with-bedrock.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- aider-chat.dist
- alpaca
- audiobookshelf
- auto-editor
- convertx
- escrotum
- escrotum.dist
- escrotum.man
- ffcast
- ffmpeg-full (ffmpeg_8-full)
- ffmpeg-full.bin (ffmpeg_8-full.bin)
- ffmpeg-full.data (ffmpeg_8-full.data)
- ffmpeg-full.dev (ffmpeg_8-full.dev)
- ffmpeg-full.doc (ffmpeg_8-full.doc)
- ffmpeg-full.lib (ffmpeg_8-full.lib)
- ffmpeg-full.man (ffmpeg_8-full.man)
- ffmpeg_4-full
- ffmpeg_4-full.bin
- ffmpeg_4-full.data
- ffmpeg_4-full.dev
- ffmpeg_4-full.lib
- ffmpeg_6-full
- ffmpeg_6-full.bin
- ffmpeg_6-full.data
- ffmpeg_6-full.dev
- ffmpeg_6-full.doc
- ffmpeg_6-full.lib
- ffmpeg_6-full.man
- ffmpeg_7-full
- ffmpeg_7-full.bin
- ffmpeg_7-full.data
- ffmpeg_7-full.dev
- ffmpeg_7-full.doc
- ffmpeg_7-full.lib
- ffmpeg_7-full.man
- ffsubsync
- ffsubsync.dist
- flowblade
- frei0r
- gavl
- git-sim
- git-sim.dist
- gruut (python313Packages.gruut)
- gruut.dist (python313Packages.gruut.dist)
- handbrake
- hikounomizu
- imagination
- immich
- jellyfin
- jellyfin-ffmpeg
- jellyfin-ffmpeg.bin
- jellyfin-ffmpeg.data
- jellyfin-ffmpeg.dev
- jellyfin-ffmpeg.doc
- jellyfin-ffmpeg.lib
- jellyfin-ffmpeg.man
- kdePackages.kamoso
- kdePackages.kamoso.debug
- kdePackages.kamoso.dev
- kdePackages.kamoso.devtools
- kdePackages.kdenlive
- kdePackages.kdenlive.debug
- kdePackages.kdenlive.dev
- kdePackages.kdenlive.devtools
- kdePackages.mlt (qt6Packages.mlt)
- kdePackages.mlt.dev (qt6Packages.mlt.dev)
- krita
- krita-plugin-gmic
- krita-unwrapped
- lacus
- lacus.dist
- libsForQt5.mlt
- libsForQt5.mlt.dev
- liquidsoap
- manim (python313Packages.manim)
- manim-slides
- manim-slides.dist
- manim.dist (python313Packages.manim.dist)
- markitdown-mcp
- markitdown-mcp.dist
- midivisualizer
- mlt
- mlt.dev
- mpvScripts.autosubsync-mpv
- newelle
- ocamlPackages.frei0r (ocamlPackages_latest.frei0r)
- open-webui
- open-webui.dist
- peek
- printrun
- printrun.dist
- python313Packages.aigpy
- python313Packages.aigpy.dist
- python313Packages.auditok
- python313Packages.auditok.dist
- python313Packages.clu
- python313Packages.clu.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.gdsfactory
- python313Packages.gdsfactory.dist
- python313Packages.gradio-client
- python313Packages.gradio-client.dist
- python313Packages.gradio-pdf
- python313Packages.gradio-pdf.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.manimgl
- python313Packages.manimgl.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist
- python313Packages.mlt
- python313Packages.mlt.dev
- python313Packages.moderngl-window
- python313Packages.moderngl-window.dist
- python313Packages.pydub
- python313Packages.pydub.dist
- python313Packages.pyglet
- python313Packages.pyglet.dist
- python313Packages.pypasser
- python313Packages.pypasser.dist
- python313Packages.pyrender
- python313Packages.pyrender.dist
- python313Packages.pytmx
- python313Packages.pytmx.dist
- python313Packages.tami4edgeapi
- python313Packages.tami4edgeapi.dist
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist
- python313Packages.vmas
- python313Packages.vmas.dist
- python314Packages.aigpy
- python314Packages.aigpy.dist
- python314Packages.auditok
- python314Packages.auditok.dist
- python314Packages.gradio-client
- python314Packages.gradio-client.dist
- python314Packages.gradio-pdf
- python314Packages.gradio-pdf.dist
- python314Packages.gruut
- python314Packages.gruut.dist
- python314Packages.lacuscore
- python314Packages.lacuscore.dist
- python314Packages.manim
- python314Packages.manim.dist
- python314Packages.manimgl
- python314Packages.manimgl.dist
- python314Packages.markitdown
- python314Packages.markitdown.dist
- python314Packages.mlt
- python314Packages.mlt.dev
- python314Packages.moderngl-window
- python314Packages.moderngl-window.dist
- python314Packages.pydub
- python314Packages.pydub.dist
- python314Packages.pyglet
- python314Packages.pyglet.dist
- python314Packages.pypasser
- python314Packages.pypasser.dist
- python314Packages.pyrender
- python314Packages.pyrender.dist
- python314Packages.pytmx
- python314Packages.pytmx.dist
- python314Packages.tami4edgeapi
- python314Packages.tami4edgeapi.dist
- restream
- rofi-screenshot
- shotcut
- synfigstudio
- szurubooru.server
- szurubooru.server.dist
- tdarr
- tdarr-node
- tdarr-server
- tests.home-assistant-components.tami4
- tidal-dl
- tidal-dl.dist
- tone
- tts
- tts.dist
- vimPlugins.aider-nvim
- wlr-layout-ui
- wlr-layout-ui.dist

Build failures seem unrelated though, on the latest branch checkout they build just fine.
