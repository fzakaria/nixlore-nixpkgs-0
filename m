From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 2.6.6 -> 2.6.7
Date: Sat, 31 Jan 2026 15:29:57 +0000
Message-ID: <485583.c3828714745@nixpkgs.nixlore.dev>
In-Reply-To: <485583@nixpkgs.nixlore.dev>
References: <485583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485583#issuecomment-3828714745
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 485583`
Commit: `b96096fdab7c4869484830af3cb25aa9dfd39e2d`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- clipgrab
- stremio
- tartube
- tartube.dist

  :x: 102 packages failed to build:

- alpaca
- castero
- castero.dist
- newelle
- python313Packages.cltk
- python313Packages.cltk.dist
- python313Packages.dalle-mini
- python313Packages.dalle-mini.dist
- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.kokoro
- python313Packages.kokoro.dist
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
- python313Packages.textacy
- python313Packages.textacy.dist
- python313Packages.textnets
- python313Packages.textnets.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python313Packages.wandb
- python313Packages.wandb.dist
- tts
- tts.dist

  :white_check_mark: 202 packages built:

- adl
- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- ani-cli
- anime-downloader
- anime-downloader.dist
- auto-editor
- backgroundremover
- backgroundremover.dist
- bluebubbles
- bluebubbles.debug
- bluebubbles.pubcache
- botamusique
- catt
- catt.dist
- celluloid
- clapper
- clapper-enhancers
- cplay-ng
- cplay-ng.dist
- curseradio
- curseradio.dist
- delfin
- deno
- dmlive
- dra-cla
- era
- feishin
- ff2mpv
- ff2mpv-go
- gallery-dl
- gallery-dl.dist
- gleam
- gonic
- gophertube
- gpodder
- gtk-pipe-viewer
- gtk-pipe-viewer.devdoc
- haruna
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
- kikoplay
- klipperscreen
- kodiPackages.sendtokodi
- linux-wallpaperengine
- liquidsoap
- lollypop
- memento
- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
- minitube
- mkchromecast
- mkchromecast.dist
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
- parabolic
- parrot
- persepolis
- photoqt
- pinchflat
- pipe-viewer
- pipe-viewer.devdoc
- pipeline
- plex-mpv-shim
- plex-mpv-shim.dist
- previewqt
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
- python313Packages.gym
- python313Packages.gym.dist
- python313Packages.gymnasium
- python313Packages.gymnasium.dist
- python313Packages.moviepy
- python313Packages.moviepy.dist
- python313Packages.mpv
- python313Packages.mpv.dist
- python313Packages.pettingzoo
- python313Packages.pettingzoo.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.stable-baselines3
- python313Packages.stable-baselines3.dist
- python313Packages.tianshou
- python313Packages.tianshou.dist
- python313Packages.tubeup
- python313Packages.tubeup.dist
- python313Packages.vmas
- python313Packages.vmas.dist
- python313Packages.yark
- python313Packages.yark.dist
- yt-dlp (python313Packages.yt-dlp)
- yt-dlp.dist (python313Packages.yt-dlp.dist)
- python314Packages.bgutil-ytdlp-pot-provider
- python314Packages.bgutil-ytdlp-pot-provider.dist
- python314Packages.bsuite
- python314Packages.bsuite.dist
- python314Packages.gym
- python314Packages.gym.dist
- python314Packages.k-diffusion
- python314Packages.k-diffusion.dist
- python314Packages.moviepy
- python314Packages.moviepy.dist
- python314Packages.mpv
- python314Packages.mpv.dist
- python314Packages.spacy-loggers
- python314Packages.spacy-loggers.dist
- python314Packages.tubeup
- python314Packages.tubeup.dist
- python314Packages.wandb
- python314Packages.wandb.dist
- python314Packages.yark
- python314Packages.yark.dist
- python314Packages.yt-dlp
- python314Packages.yt-dlp.dist
- qimgv
- qtgreet
- quarto
- quartoMinimal
- radiance-vj
- radio-cli
- radioboat
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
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
- svp
- switchfin
- szurubooru.server
- szurubooru.server.dist
- tartube-yt-dlp
- tartube-yt-dlp.dist
- tests.home-assistant-component-tests.media_extractor
- tomato-c
- tuba
- varia
- vidcutter
- vidcutter.dist
- video-downloader
- windmill
- wtwitch
- yewtube
- yewtube.dist
- youtube-tui
- ytcc
- ytcc.dist
- ytdl-sub
- ytdl-sub.dist
- ytdownloader
- ytfzf
- ytmdl
- ytmdl.dist
- ytui-music

---

Error logs: `x86_64-linux`

castero
<pre>      ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    File &quot;/build/source/castero/menus/episodemenu.py&quot;, line 100, in _request_source_episodes
      self.display()
      ~~~~~~~~~~~~^^
    File &quot;/build/source/castero/menu.py&quot;, line 169, in display
      items = self._items
              ^^^^^^^^^^^
    File &quot;/build/source/castero/menus/episodemenu.py&quot;, line 35, in _items
      &quot;attr&quot;: curses.color_pair(5) if episode.played else curses.A_NORMAL,
              ~~~~~~~~~~~~~~~~~^^^
  _curses.error: must call initscr() first

  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_menu_episode.py::test_menu_episode_item - assert None == episode1
========== 1 failed, 227 passed, 6 deselected, 66 warnings in 46.98s ===========</pre>

python313Packages.torchrl
<pre>SKIPPED [8] test/test_transforms.py:1645: Testing R3M on cuda only
SKIPPED [2] test/test_transforms.py:1694: Testing R3M on cuda only
SKIPPED [1] test/test_transforms.py:1746: no dm_control detected
SKIPPED [2] test/test_transforms.py:8919: Testing VIP on cuda only
SKIPPED [4] test/test_transforms.py:8955: Testing VIP on cuda only
SKIPPED [1] test/test_transforms.py:9054: Testing VIP on cuda only
SKIPPED [8] test/test_transforms.py:9146: Testing VIP on cuda only
SKIPPED [2] test/test_transforms.py:9193: Testing VIP on cuda only
SKIPPED [2] test/test_transforms.py:9377: VC1 should run on cuda
SKIPPED [2] test/test_transforms.py:9458: VC1 should run on cuda
SKIPPED [1] test/test_transforms.py:9784: Nested spawned multiprocessed is currently failing in python 3.11. See https://github.com/python/cpython/pull/108568 for info and fix.
SKIPPED [1] test/test_transforms.py:10021: CUDA not available
SKIPPED [1] test/test_transforms.py:10021: MPS not available
SKIPPED [1] test/test_transforms.py:10256: Nested spawned multiprocessed is currently failing in python 3.11. See https://github.com/python/cpython/pull/108568 for info and fix.
SKIPPED [1] test/test_transforms.py:10915: no cuda device found
SKIPPED [1] test/test_transforms.py:11591: no dm_control detected
FAILED test/services/test_python_executor_service.py::TestPythonExecutorService::test_service_execution - ray.exceptions.GetTimeoutError: Get timed out: some object(s) not ready.
FAILED test/services/test_python_executor_service.py::TestPythonExecutorService::test_service_execution_error - ray.exceptions.GetTimeoutError: Get timed out: some object(s) not ready.
= 2 failed, 21148 passed, 3090 skipped, 2456 deselected, 82771 warnings in 3390.29s (0:56:30) =
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>

python313Packages.wandb
<pre>    |     result = self.test_runner(data, run)
    |   File &quot;/nix/store/kikrvh4jw0kvwh0crciinnq3a774bzf6-python3.13-hypothesis-6.145.1/lib/python3.13/site-packages/hypothesis/core.py&quot;, line 821, in default_executor
    |     return function(data)
    |   File &quot;/nix/store/kikrvh4jw0kvwh0crciinnq3a774bzf6-python3.13-hypothesis-6.145.1/lib/python3.13/site-packages/hypothesis/core.py&quot;, line 1094, in run
    |     return test(*args, **kwargs)
    |   File &quot;/build/source/tests/unit_tests/test_automations/test_filters.py&quot;, line 183, in test_not_from_dict
    |     def test_not_from_dict(orig_dict: dict[str, Any]):
    |                    ^^^^^^^^^^^^
    |   File &quot;/nix/store/kikrvh4jw0kvwh0crciinnq3a774bzf6-python3.13-hypothesis-6.145.1/lib/python3.13/site-packages/hypothesis/core.py&quot;, line 1028, in test
    |     raise DeadlineExceeded(
    |         datetime.timedelta(seconds=runtime), self.settings.deadline
    |     )
    | hypothesis.errors.DeadlineExceeded: Test took 1612.27ms, which exceeds the deadline of 1000.00ms. If you expect test cases to take this long, you can use @settings(deadline=...) to either set a higher deadline, or to disable it with deadline=None.
    +------------------------------------
---------------------------- Captured stderr setup -----------------------------
Setting COVERAGE_FILE to /build/source/.coverage
=========================== short test summary info ============================
FAILED tests/unit_tests/test_automations/test_filters.py::test_or_from_validated_op - DeadlineExceeded(&#x27;Test took 1332.04ms, which exceeds the deadline of 1000.00ms. If you expect test cases to take this long, you can use @settings(deadline=...) to either set a higher deadline, or to disable it with deadline=None.&#x27;) [single exception in FlakyFailure]
FAILED tests/unit_tests/test_automations/test_filters.py::test_not_from_dict - DeadlineExceeded(&#x27;Test took 1612.27ms, which exceeds the deadline of 1000.00ms. If you expect test cases to take this long, you can use @settings(deadline=...) to either set a higher deadline, or to disable it with deadline=None.&#x27;) [single exception in FlakyFailure]
= 2 failed, 2046 passed, 195 skipped, 3 xfailed, 5 xpassed in 407.27s (0:06:47) =</pre>
