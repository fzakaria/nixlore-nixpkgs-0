From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-25.11] deno: fix CVE-2026-22863
Date: Sun, 18 Jan 2026 07:53:55 +0000
Message-ID: <481012.c3765028452@nixpkgs.nixlore.dev>
In-Reply-To: <481012@nixpkgs.nixlore.dev>
References: <481012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481012#issuecomment-3765028452
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 481012`
Commit: `9fe92e6370a2513bf553b2075ea125d2d539a971`

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- gpodder
- pinchflat
- switchfin

  :white_check_mark: 286 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- ani-cli
- auto-editor
- backgroundremover
- backgroundremover.dist
- botamusique
- catt
- catt.dist
- cplay-ng
- cplay-ng.dist
- curseradio
- curseradio.dist
- deno
- dmlive
- dra-cla
- era
- ff2mpv
- ff2mpv-go
- gallery-dl
- gallery-dl.dist
- gleam
- gonic
- gophertube
- gtk-pipe-viewer
- gtk-pipe-viewer.devdoc
- hydrus
- hydrus.doc
- invidtui
- jellyfin-mpv-shim
- jellyfin-mpv-shim.dist
- jellyfin-tui
- jellytui
- kodiPackages.sendtokodi
- moodle-dl
- moodle-dl.dist
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- mopidy-youtube.dist (mopidyPackages.mopidy-youtube.dist)
- mov-cli
- mov-cli.dist
- mpv
- mpvScripts.mpv-playlistmanager
- parrot
- persepolis
- pipe-viewer
- pipe-viewer.devdoc
- previewqt
- python312Packages.baselines
- python312Packages.baselines.dist
- python312Packages.bgutil-ytdlp-pot-provider
- python312Packages.bgutil-ytdlp-pot-provider.dist
- python312Packages.bsuite
- python312Packages.bsuite.dist
- python312Packages.fastai
- python312Packages.fastai.dist
- python312Packages.gym
- python312Packages.gym.dist
- python312Packages.k-diffusion
- python312Packages.k-diffusion.dist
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
- python312Packages.llama-index-vector-stores-qdrant
- python312Packages.llama-index-vector-stores-qdrant.dist
- python312Packages.llama-index.dist
- python312Packages.llama-parse
- python312Packages.llama-parse.dist
- python312Packages.moviepy
- python312Packages.moviepy.dist
- python312Packages.mpv
- python312Packages.mpv.dist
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
- python312Packages.textacy
- python312Packages.textacy.dist
- python312Packages.textnets
- python312Packages.textnets.dist
- python312Packages.tubeup
- python312Packages.tubeup.dist
- python312Packages.wandb
- python312Packages.wandb.dist
- python312Packages.yark
- python312Packages.yark.dist
- python312Packages.yt-dlp
- python312Packages.yt-dlp.dist
- python313Packages.baselines
- python313Packages.baselines.dist
- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.bgutil-ytdlp-pot-provider.dist
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.gym
- python313Packages.gym.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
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
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-index-vector-stores-qdrant.dist
- python313Packages.llama-index.dist
- python313Packages.llama-parse
- python313Packages.llama-parse.dist
- python313Packages.moviepy
- python313Packages.moviepy.dist
- python313Packages.mpv
- python313Packages.mpv.dist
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
- python313Packages.tubeup
- python313Packages.tubeup.dist
- python313Packages.wandb
- python313Packages.wandb.dist
- python313Packages.yark
- python313Packages.yark.dist
- yt-dlp (python313Packages.yt-dlp)
- yt-dlp.dist (python313Packages.yt-dlp.dist)
- quarto
- quartoMinimal
- radio-cli
- rstudio
- rstudioWrapper
- shira
- shira.dist
- silverbullet
- somafm-cli
- spotdl
- spotdl.dist
- subtitleedit
- szurubooru.server
- szurubooru.server.dist
- tomato-c
- tts
- tts.dist
- video-downloader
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

Error logs: `aarch64-darwin`

gpodder
<pre>
                    if sys.platform == &quot;darwin&quot; and port == 5000:
                        print(
                            &quot;On macOS, try searching for and disabling&quot;
                            &quot; &#x27;AirPlay Receiver&#x27; in System Settings.&quot;,
                            file=sys.stderr,
                        )

&gt;               sys.exit(1)
E               SystemExit: 1

/nix/store/2ykxsil67biadyvk7f7dxl1qmigapy57-python3.13-werkzeug-3.1.4/lib/python3.13/site-packages/werkzeug/serving.py:782: SystemExit
---------------------------- Captured stderr setup -----------------------------
Operation not permitted
=========================== short test summary info ============================
ERROR tests/test_feedcore.py::test_easy - SystemExit: 1
ERROR tests/test_feedcore.py::test_redirect - SystemExit: 1
ERROR tests/test_feedcore.py::test_redirect_loop - SystemExit: 1
ERROR tests/test_feedcore.py::test_temporary_error_retry - SystemExit: 1
============================== 4 errors in 0.49s ===============================</pre>

pinchflat
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/0g0xx03cs05kghng16r4bl5wnr2689wy-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
** (Mix) failed to open a TCP socket while acquiring a lock, reason: :eperm</pre>

switchfin
<pre>In file included from /nix/var/nix/b/2m038adplky4x76x6s41vp7b30/source/library/borealis/library/include/borealis/core/platform.hpp:22:
/nix/var/nix/b/2m038adplky4x76x6s41vp7b30/source/library/borealis/library/include/borealis/core/i18n.hpp:95:28: warning: identifier &#x27;_i18n&#x27; preceded by whitespace in a literal operator declaration is deprecated [-Wdeprecated-literal-operator]
   95 |     std::string operator&quot;&quot; _i18n(const char* str, size_t len);
      |                 ~~~~~~~~~~~^~~~~
      |                 operator&quot;&quot;_i18n
2 warnings generated.
6 warnings generated.
6 warnings generated.
6 warnings generated.
6 warnings generated.
6 warnings generated.
6 warnings generated.
6 warnings generated.
6 warnings generated.
[100%] Linking CXX executable Switchfin.app/Contents/MacOS/Switchfin
ld: library not found for -lstdc++fs
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [CMakeFiles/Switchfin.dir/build.make:1171: Switchfin.app/Contents/MacOS/Switchfin] Error 1
make[1]: *** [CMakeFiles/Makefile2:238: CMakeFiles/Switchfin.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
