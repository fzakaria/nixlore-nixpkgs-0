From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.curl-cffi: pin python-websockets at 12.0 and disable problematic tests
Date: Tue, 04 Nov 2025 02:20:51 +0000
Message-ID: <458241.c3483450620@nixpkgs.nixlore.dev>
In-Reply-To: <458241@nixpkgs.nixlore.dev>
References: <458241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458241#issuecomment-3483450620
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 458241`
Commit: `11b8cc357eadd94618b541b5d8a35a13885651ab`

---
### `x86_64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- clipgrab
- jellyfin-media-player
- stremio
- tartube
- tartube.dist

  :x: 6 packages failed to build:

- kikoplay
- qtgreet
- svp
- ytcc
- ytcc.dist
- ytui-music

  :white_check_mark: 403 packages built:

- adl
- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- alpaca
- ani-cli
- anime-downloader
- anime-downloader.dist
- auto-editor
- backgroundremover
- backgroundremover.dist
- beanprice
- beanprice.dist
- bluebubbles
- bluebubbles.debug
- bluebubbles.pubcache
- botamusique
- castero
- castero.dist
- catt
- catt.dist
- celluloid
- cgt-calc
- cgt-calc.dist
- clapper
- clapper-enhancers
- cplay-ng
- cplay-ng.dist
- curseradio
- curseradio.dist
- delfin
- dmlive
- dra-cla
- ff2mpv
- ff2mpv-go
- gallery-dl
- gallery-dl.dist
- gonic
- gophertube
- gpodder
- gtk-pipe-viewer
- gtk-pipe-viewer.devdoc
- haruna
- home-assistant-component-tests.media_extractor
- hydrus
- hydrus.doc
- hypnotix
- invidtui
- jellyfin-mpv-shim
- jellyfin-mpv-shim.dist
- jellyfin-tui
- jellytui
- jftui
- kdePackages.audiotube
- kdePackages.audiotube.debug
- kdePackages.audiotube.dev
- kdePackages.audiotube.devtools
- kdePackages.kalarm
- kdePackages.kalarm.debug
- kdePackages.kalarm.dev
- kdePackages.kalarm.devtools
- kdePackages.plasmatube
- kdePackages.plasmatube.debug
- kdePackages.plasmatube.dev
- kdePackages.plasmatube.devtools
- klipperscreen
- kodiPackages.sendtokodi
- komikku
- linux-wallpaperengine
- liquidsoap
- lollypop
- memento
- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
- minitube
- monophony
- monophony.dist
- moodle-dl
- moodle-dl.dist
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- mopidy-youtube.dist (mopidyPackages.mopidy-youtube.dist)
- mov-cli
- mov-cli.dist
- mpc-qt
- mpv
- mpv-handler
- mpvScripts.mpv-playlistmanager
- mpvpaper
- newelle
- oneanime
- oneanime.debug
- oneanime.pubcache
- parabolic
- parrot
- persepolis
- photoqt
- pinchflat
- pipe-viewer
- pipe-viewer.devdoc
- plex-mpv-shim
- plex-mpv-shim.dist
- previewqt
- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.baselines
- python312Packages.baselines.dist
- python312Packages.bgutil-ytdlp-pot-provider
- python312Packages.bgutil-ytdlp-pot-provider.dist
- python312Packages.brax
- python312Packages.brax.dist
- python312Packages.bsuite
- python312Packages.bsuite.dist
- python312Packages.curl-cffi
- python312Packages.curl-cffi.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.fastai
- python312Packages.fastai.dist
- python312Packages.gym
- python312Packages.gym.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.k-diffusion
- python312Packages.k-diffusion.dist
- python312Packages.lerobot
- python312Packages.lerobot.dist
- python312Packages.llama-cloud-services
- python312Packages.llama-cloud-services.dist
- python312Packages.llama-index
- python312Packages.llama-index-cli
- python312Packages.llama-index-cli.dist
- python312Packages.llama-index-core
- python312Packages.llama-index-core.dist
- python312Packages.llama-index-embeddings-gemini
- python312Packages.llama-index-embeddings-gemini.dist
- python312Packages.llama-index-embeddings-google
- python312Packages.llama-index-embeddings-google.dist
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-huggingface.dist
- python312Packages.llama-index-embeddings-ollama
- python312Packages.llama-index-embeddings-ollama.dist
- python312Packages.llama-index-embeddings-openai
- python312Packages.llama-index-embeddings-openai.dist
- python312Packages.llama-index-graph-stores-nebula
- python312Packages.llama-index-graph-stores-nebula.dist
- python312Packages.llama-index-graph-stores-neo4j
- python312Packages.llama-index-graph-stores-neo4j.dist
- python312Packages.llama-index-graph-stores-neptune
- python312Packages.llama-index-graph-stores-neptune.dist
- python312Packages.llama-index-indices-managed-llama-cloud
- python312Packages.llama-index-indices-managed-llama-cloud.dist
- python312Packages.llama-index-legacy
- python312Packages.llama-index-legacy.dist
- python312Packages.llama-index-llms-ollama
- python312Packages.llama-index-llms-ollama.dist
- python312Packages.llama-index-llms-openai
- python312Packages.llama-index-llms-openai-like
- python312Packages.llama-index-llms-openai-like.dist
- python312Packages.llama-index-llms-openai.dist
- python312Packages.llama-index-multi-modal-llms-openai
- python312Packages.llama-index-multi-modal-llms-openai.dist
- python312Packages.llama-index-node-parser-docling
- python312Packages.llama-index-node-parser-docling.dist
- python312Packages.llama-index-readers-database
- python312Packages.llama-index-readers-database.dist
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-file.dist
- python312Packages.llama-index-readers-json
- python312Packages.llama-index-readers-json.dist
- python312Packages.llama-index-readers-llama-parse
- python312Packages.llama-index-readers-llama-parse.dist
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-s3.dist
- python312Packages.llama-index-readers-twitter
- python312Packages.llama-index-readers-twitter.dist
- python312Packages.llama-index-readers-txtai
- python312Packages.llama-index-readers-txtai.dist
- python312Packages.llama-index-readers-weather
- python312Packages.llama-index-readers-weather.dist
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-chroma.dist
- python312Packages.llama-index-vector-stores-google
- python312Packages.llama-index-vector-stores-google.dist
- python312Packages.llama-index-vector-stores-milvus
- python312Packages.llama-index-vector-stores-milvus.dist
- python312Packages.llama-index-vector-stores-postgres
- python312Packages.llama-index-vector-stores-postgres.dist
- python312Packages.llama-index-vector-stores-qdrant
- python312Packages.llama-index-vector-stores-qdrant.dist
- python312Packages.llama-index.dist
- python312Packages.llama-parse
- python312Packages.llama-parse.dist
- python312Packages.minari
- python312Packages.minari.dist
- python312Packages.moviepy
- python312Packages.moviepy.dist
- python312Packages.mpv
- python312Packages.mpv.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.spacy
- python312Packages.spacy-curated-transformers
- python312Packages.spacy-curated-transformers.dist
- python312Packages.spacy-loggers
- python312Packages.spacy-loggers.dist
- python312Packages.spacy-lookups-data
- python312Packages.spacy-lookups-data.dist
- python312Packages.spacy-transformers
- python312Packages.spacy-transformers.dist
- python312Packages.spacy.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist
- python312Packages.textacy
- python312Packages.textacy.dist
- python312Packages.textnets
- python312Packages.textnets.dist
- python312Packages.tianshou
- python312Packages.tianshou.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- python312Packages.tubeup
- python312Packages.tubeup.dist
- python312Packages.wandb
- python312Packages.wandb.dist
- python312Packages.yark
- python312Packages.yark.dist
- python312Packages.yfinance
- python312Packages.yfinance.dist
- python312Packages.yt-dlp
- python312Packages.yt-dlp-light
- python312Packages.yt-dlp-light.dist
- python312Packages.yt-dlp.dist
- python313Packages.ale-py
- python313Packages.ale-py.dist
- python313Packages.baselines
- python313Packages.baselines.dist
- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.bgutil-ytdlp-pot-provider.dist
- python313Packages.brax
- python313Packages.brax.dist
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.curl-cffi
- python313Packages.curl-cffi.dist
- python313Packages.dalle-mini
- python313Packages.dalle-mini.dist
- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.gym
- python313Packages.gym.dist
- python313Packages.gymnasium
- python313Packages.gymnasium.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.llama-cloud-services
- python313Packages.llama-cloud-services.dist
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-cli.dist
- python313Packages.llama-index-core
- python313Packages.llama-index-core.dist
- python313Packages.llama-index-embeddings-gemini
- python313Packages.llama-index-embeddings-gemini.dist
- python313Packages.llama-index-embeddings-google
- python313Packages.llama-index-embeddings-google.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-ollama.dist
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-openai.dist
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neo4j.dist
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-graph-stores-neptune.dist
- python313Packages.llama-index-indices-managed-llama-cloud
- python313Packages.llama-index-indices-managed-llama-cloud.dist
- python313Packages.llama-index-legacy
- python313Packages.llama-index-legacy.dist
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-ollama.dist
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-llms-openai-like.dist
- python313Packages.llama-index-llms-openai.dist
- python313Packages.llama-index-multi-modal-llms-openai
- python313Packages.llama-index-multi-modal-llms-openai.dist
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-node-parser-docling.dist
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-readers-database.dist
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-json.dist
- python313Packages.llama-index-readers-llama-parse
- python313Packages.llama-index-readers-llama-parse.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-twitter.dist
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-txtai.dist
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-readers-weather.dist
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma.dist
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-google.dist
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-milvus.dist
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-postgres.dist
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-index-vector-stores-qdrant.dist
- python313Packages.llama-index.dist
- python313Packages.llama-parse
- python313Packages.llama-parse.dist
- python313Packages.moviepy
- python313Packages.moviepy.dist
- python313Packages.mpv
- python313Packages.mpv.dist
- python313Packages.pettingzoo
- python313Packages.pettingzoo.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-curated-transformers.dist
- python313Packages.spacy-loggers
- python313Packages.spacy-loggers.dist
- python313Packages.spacy-lookups-data
- python313Packages.spacy-lookups-data.dist
- python313Packages.spacy-transformers
- python313Packages.spacy-transformers.dist
- python313Packages.spacy.dist
- python313Packages.stable-baselines3
- python313Packages.stable-baselines3.dist
- python313Packages.textacy
- python313Packages.textacy.dist
- python313Packages.textnets
- python313Packages.textnets.dist
- python313Packages.tianshou
- python313Packages.tianshou.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python313Packages.tubeup
- python313Packages.tubeup.dist
- python313Packages.wandb
- python313Packages.wandb.dist
- python313Packages.yark
- python313Packages.yark.dist
- python313Packages.yfinance
- python313Packages.yfinance.dist
- yt-dlp (python313Packages.yt-dlp)
- yt-dlp-light (python313Packages.yt-dlp-light)
- yt-dlp-light.dist (python313Packages.yt-dlp-light.dist)
- yt-dlp.dist (python313Packages.yt-dlp.dist)
- qimgv
- radio-cli
- radioboat
- sharedown
- shira
- shira.dist
- simple-live-app
- simple-live-app.debug
- simple-live-app.pubcache
- somafm-cli
- spotdl
- spotdl.dist
- subtitleedit
- switchfin
- szurubooru.server
- szurubooru.server.dist
- tartube-yt-dlp
- tartube-yt-dlp.dist
- tomato-c
- tts
- tts.dist
- tuba
- varia
- vidcutter
- vidcutter.dist
- video-downloader
- wtwitch
- yewtube
- yewtube.dist
- youtube-tui
- ytdl-sub
- ytdl-sub.dist
- ytdownloader
- ytfzf
- ytmdl
- ytmdl.dist

---

Error logs: `x86_64-linux`

ytcc
<pre>E            +  where 1 = &lt;Result SystemExit(1)&gt;.exit_code

tests/test_cli.py:226: AssertionError
________________________________ test_pipe_mark ________________________________

cli_runner = &lt;function cli_runner.&lt;locals&gt;.context at 0x7ffff3d125c0&gt;

    def test_pipe_mark(cli_runner):
        with cli_runner() as runner:
            result = runner(&quot;ls&quot;, subscribe=True, update=True)
            result = runner(&quot;mark&quot;, input=result.stdout)
&gt;           assert result.exit_code == 0
E           assert 1 == 0
E            +  where 1 = &lt;Result SystemExit(1)&gt;.exit_code

tests/test_cli.py:272: AssertionError
=========================== short test summary info ============================
FAILED tests/test_cli.py::test_cleanup - assert 1 == 0
FAILED tests/test_cli.py::test_pipe_mark - assert 1 == 0
================= 2 failed, 19 passed, 12 deselected in 4.35s ==================</pre>

ytui-music
<pre>219 |                     playlist_state = &amp;mut (&amp;mut (*state_ptr)).playlistbar.1;
    |                                           +++++             +

error: implicit autoref creates a reference to the dereference of a raw pointer
   --&gt; front-end/src/ui/mod.rs:220:41
    |
220 |                     artist_state = &amp;mut (*state_ptr).artistbar.1;
    |                                         ^^---------^^^^^^^^^^^
    |                                           |
    |                                           this raw pointer has type `*mut std::sync::MutexGuard&lt;&#x27;_, State&lt;&#x27;_&gt;&gt;`
    |
    = note: creating a reference requires the pointer target to be valid and imposes aliasing requirements
    = note: references are created through calls to explicit `Deref(Mut)::deref(_mut)` implementations
help: try using a raw pointer method instead; or if this reference is intentional, make it explicit
    |
220 |                     artist_state = &amp;mut (&amp;mut (*state_ptr)).artistbar.1;
    |                                         +++++             +

warning: `ytui_music` (bin &quot;ytui_music&quot;) generated 3 warnings
error: could not compile `ytui_music` (bin &quot;ytui_music&quot;) due to 3 previous errors; 3 warnings emitted</pre>
