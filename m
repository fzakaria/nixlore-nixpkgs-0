From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] yt-dlp: 2026.03.17 -> 2026.06.09
Date: Fri, 12 Jun 2026 22:31:58 +0000
Message-ID: <530360.c4695956499@nixpkgs.nixlore.dev>
In-Reply-To: <530360@nixpkgs.nixlore.dev>
References: <530360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530360#issuecomment-4695956499
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 530360`
Commit: `b08e883325fef5c55b5754b443e03b7b7314ee58`

---
### `x86_64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- clipgrab
- python312Packages.torchrl
- python313Packages.torchrl
- stremio
- tartube

  :x: 2 packages failed to build:

- python312Packages.lerobot
- python313Packages.lerobot

  :white_check_mark: 225 packages built:

- adl
- aider-chat-full
- aider-chat-with-help
- alpaca
- ani-cli
- anime-downloader
- auto-editor
- backgroundremover
- bluebubbles
- botamusique
- castero
- catt
- celluloid
- clapper
- clapper-enhancers
- cplay-ng
- curseradio
- delfin
- dmlive
- dra-cla
- ff2mpv
- ff2mpv-go
- gallery-dl
- gonic
- gophertube
- gpodder
- gtk-pipe-viewer
- haruna
- home-assistant-component-tests.media_extractor
- hydrus
- hypnotix
- invidtui
- jellyfin-mpv-shim
- jellyfin-tui
- jellytui
- jftui
- kdePackages.audiotube
- kdePackages.kalarm
- kdePackages.plasmatube
- kikoplay
- klipperscreen
- kodiPackages.sendtokodi
- linux-wallpaperengine
- liquidsoap
- lollypop
- memento
- minari (python313Packages.minari)
- minitube
- monophony
- moodle-dl
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- mov-cli
- mpc-qt
- mpv
- mpv-handler
- mpvScripts.mpv-playlistmanager
- mpvpaper
- newelle
- parabolic
- parrot
- persepolis
- photoqt
- pinchflat
- pipe-viewer
- pipeline
- plex-mpv-shim
- previewqt
- python312Packages.ale-py
- python312Packages.baselines
- python312Packages.bgutil-ytdlp-pot-provider
- python312Packages.brax
- python312Packages.bsuite
- python312Packages.dalle-mini
- python312Packages.fastai
- python312Packages.gym
- python312Packages.gymnasium
- python312Packages.k-diffusion
- python312Packages.kokoro
- python312Packages.llama-cloud-services
- python312Packages.llama-index
- python312Packages.llama-index-cli
- python312Packages.llama-index-core
- python312Packages.llama-index-embeddings-gemini
- python312Packages.llama-index-embeddings-google
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-ollama
- python312Packages.llama-index-embeddings-openai
- python312Packages.llama-index-graph-stores-nebula
- python312Packages.llama-index-graph-stores-neo4j
- python312Packages.llama-index-graph-stores-neptune
- python312Packages.llama-index-indices-managed-llama-cloud
- python312Packages.llama-index-legacy
- python312Packages.llama-index-llms-ollama
- python312Packages.llama-index-llms-openai
- python312Packages.llama-index-llms-openai-like
- python312Packages.llama-index-multi-modal-llms-openai
- python312Packages.llama-index-node-parser-docling
- python312Packages.llama-index-readers-database
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-json
- python312Packages.llama-index-readers-llama-parse
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-twitter
- python312Packages.llama-index-readers-txtai
- python312Packages.llama-index-readers-weather
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-google
- python312Packages.llama-index-vector-stores-milvus
- python312Packages.llama-index-vector-stores-postgres
- python312Packages.llama-index-vector-stores-qdrant
- python312Packages.llama-parse
- python312Packages.minari
- python312Packages.moviepy
- python312Packages.mpv
- python312Packages.pettingzoo
- python312Packages.shimmy
- python312Packages.skrl
- python312Packages.spacy
- python312Packages.spacy-curated-transformers
- python312Packages.spacy-loggers
- python312Packages.spacy-lookups-data
- python312Packages.spacy-transformers
- python312Packages.stable-baselines3
- python312Packages.textacy
- python312Packages.textnets
- python312Packages.tianshou
- python312Packages.tubeup
- python312Packages.vmas
- python312Packages.wandb
- python312Packages.yark
- python312Packages.yt-dlp
- python312Packages.yt-dlp-light
- python313Packages.ale-py
- python313Packages.baselines
- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.brax
- python313Packages.bsuite
- python313Packages.dalle-mini
- python313Packages.fastai
- python313Packages.gym
- python313Packages.gymnasium
- python313Packages.k-diffusion
- python313Packages.kokoro
- python313Packages.llama-cloud-services
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-core
- python313Packages.llama-index-embeddings-gemini
- python313Packages.llama-index-embeddings-google
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-indices-managed-llama-cloud
- python313Packages.llama-index-legacy
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-multi-modal-llms-openai
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-llama-parse
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-parse
- python313Packages.moviepy
- python313Packages.mpv
- python313Packages.pettingzoo
- python313Packages.shimmy
- python313Packages.skrl
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-loggers
- python313Packages.spacy-lookups-data
- python313Packages.spacy-transformers
- python313Packages.stable-baselines3
- python313Packages.textacy
- python313Packages.textnets
- python313Packages.tianshou
- python313Packages.tubeup
- python313Packages.vmas
- python313Packages.wandb
- python313Packages.yark
- yt-dlp (python313Packages.yt-dlp)
- yt-dlp-light (python313Packages.yt-dlp-light)
- qimgv
- qtgreet
- radio-cli
- radioboat
- sharedown
- shira
- simple-live-app
- somafm-cli
- spotdl
- stremio-linux-shell
- subtitleedit
- svp
- switchfin
- szurubooru.server
- tartube-yt-dlp
- tomato-c
- tts
- tuba
- varia
- vidcutter
- video-downloader
- wtwitch
- yewtube
- youtube-tui
- ytcc
- ytdl-sub
- ytdownloader
- ytfzf
- ytmdl
- ytui-music

---
### `aarch64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- clipgrab
- stremio
- tartube

  :x: 2 packages failed to build:

- python312Packages.lerobot
- python313Packages.lerobot

  :white_check_mark: 219 packages built:

- adl
- aider-chat-full
- aider-chat-with-help
- ani-cli
- anime-downloader
- auto-editor
- backgroundremover
- bluebubbles
- botamusique
- castero
- catt
- celluloid
- clapper
- clapper-enhancers
- cplay-ng
- curseradio
- delfin
- dmlive
- dra-cla
- ff2mpv
- ff2mpv-go
- gallery-dl
- gonic
- gophertube
- gpodder
- gtk-pipe-viewer
- haruna
- home-assistant-component-tests.media_extractor
- hydrus
- hypnotix
- invidtui
- jellyfin-mpv-shim
- jellyfin-tui
- jellytui
- jftui
- kdePackages.audiotube
- kdePackages.kalarm
- kdePackages.plasmatube
- kikoplay
- klipperscreen
- kodiPackages.sendtokodi
- liquidsoap
- lollypop
- memento
- minari (python313Packages.minari)
- minitube
- monophony
- moodle-dl
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- mov-cli
- mpc-qt
- mpv
- mpv-handler
- mpvScripts.mpv-playlistmanager
- mpvpaper
- newelle
- parabolic
- parrot
- persepolis
- photoqt
- pinchflat
- pipe-viewer
- pipeline
- plex-mpv-shim
- previewqt
- python312Packages.ale-py
- python312Packages.baselines
- python312Packages.bgutil-ytdlp-pot-provider
- python312Packages.brax
- python312Packages.bsuite
- python312Packages.dalle-mini
- python312Packages.fastai
- python312Packages.gym
- python312Packages.gymnasium
- python312Packages.kokoro
- python312Packages.llama-cloud-services
- python312Packages.llama-index
- python312Packages.llama-index-cli
- python312Packages.llama-index-core
- python312Packages.llama-index-embeddings-gemini
- python312Packages.llama-index-embeddings-google
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-ollama
- python312Packages.llama-index-embeddings-openai
- python312Packages.llama-index-graph-stores-nebula
- python312Packages.llama-index-graph-stores-neo4j
- python312Packages.llama-index-graph-stores-neptune
- python312Packages.llama-index-indices-managed-llama-cloud
- python312Packages.llama-index-legacy
- python312Packages.llama-index-llms-ollama
- python312Packages.llama-index-llms-openai
- python312Packages.llama-index-llms-openai-like
- python312Packages.llama-index-multi-modal-llms-openai
- python312Packages.llama-index-node-parser-docling
- python312Packages.llama-index-readers-database
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-json
- python312Packages.llama-index-readers-llama-parse
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-twitter
- python312Packages.llama-index-readers-txtai
- python312Packages.llama-index-readers-weather
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-google
- python312Packages.llama-index-vector-stores-milvus
- python312Packages.llama-index-vector-stores-postgres
- python312Packages.llama-index-vector-stores-qdrant
- python312Packages.llama-parse
- python312Packages.minari
- python312Packages.moviepy
- python312Packages.mpv
- python312Packages.pettingzoo
- python312Packages.shimmy
- python312Packages.skrl
- python312Packages.spacy
- python312Packages.spacy-curated-transformers
- python312Packages.spacy-loggers
- python312Packages.spacy-lookups-data
- python312Packages.spacy-transformers
- python312Packages.stable-baselines3
- python312Packages.textacy
- python312Packages.textnets
- python312Packages.tianshou
- python312Packages.tubeup
- python312Packages.vmas
- python312Packages.wandb
- python312Packages.yark
- python312Packages.yt-dlp
- python312Packages.yt-dlp-light
- python313Packages.ale-py
- python313Packages.baselines
- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.brax
- python313Packages.bsuite
- python313Packages.dalle-mini
- python313Packages.fastai
- python313Packages.gym
- python313Packages.gymnasium
- python313Packages.kokoro
- python313Packages.llama-cloud-services
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-core
- python313Packages.llama-index-embeddings-gemini
- python313Packages.llama-index-embeddings-google
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-indices-managed-llama-cloud
- python313Packages.llama-index-legacy
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-multi-modal-llms-openai
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-llama-parse
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-parse
- python313Packages.moviepy
- python313Packages.mpv
- python313Packages.pettingzoo
- python313Packages.shimmy
- python313Packages.skrl
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-loggers
- python313Packages.spacy-lookups-data
- python313Packages.spacy-transformers
- python313Packages.stable-baselines3
- python313Packages.textacy
- python313Packages.textnets
- python313Packages.tianshou
- python313Packages.tubeup
- python313Packages.vmas
- python313Packages.wandb
- python313Packages.yark
- yt-dlp (python313Packages.yt-dlp)
- yt-dlp-light (python313Packages.yt-dlp-light)
- qimgv
- qtgreet
- radio-cli
- radioboat
- sharedown
- shira
- simple-live-app
- somafm-cli
- spotdl
- stremio-linux-shell
- subtitleedit
- switchfin
- szurubooru.server
- tartube-yt-dlp
- tomato-c
- tuba
- varia
- vidcutter
- video-downloader
- wtwitch
- yewtube
- youtube-tui
- ytcc
- ytdl-sub
- ytdownloader
- ytfzf
- ytmdl
- ytui-music

---
### `x86_64-darwin`

  :x: 3 packages failed to build:

- gpodder
- pinchflat
- switchfin

  :white_check_mark: 152 packages built:

- aider-chat-full
- aider-chat-with-help
- ani-cli
- auto-editor
- backgroundremover
- botamusique
- catt
- cplay-ng
- curseradio
- dmlive
- dra-cla
- ff2mpv
- ff2mpv-go
- gallery-dl
- gonic
- gophertube
- gtk-pipe-viewer
- hydrus
- invidtui
- jellyfin-mpv-shim
- jellyfin-tui
- jellytui
- kodiPackages.sendtokodi
- moodle-dl
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- mov-cli
- mpv
- mpvScripts.mpv-playlistmanager
- parrot
- persepolis
- pipe-viewer
- previewqt
- python312Packages.bgutil-ytdlp-pot-provider
- python312Packages.bsuite
- python312Packages.fastai
- python312Packages.gym
- python312Packages.k-diffusion
- python312Packages.llama-cloud-services
- python312Packages.llama-index
- python312Packages.llama-index-cli
- python312Packages.llama-index-core
- python312Packages.llama-index-embeddings-gemini
- python312Packages.llama-index-embeddings-google
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-ollama
- python312Packages.llama-index-embeddings-openai
- python312Packages.llama-index-graph-stores-nebula
- python312Packages.llama-index-graph-stores-neo4j
- python312Packages.llama-index-graph-stores-neptune
- python312Packages.llama-index-indices-managed-llama-cloud
- python312Packages.llama-index-legacy
- python312Packages.llama-index-llms-ollama
- python312Packages.llama-index-llms-openai
- python312Packages.llama-index-llms-openai-like
- python312Packages.llama-index-multi-modal-llms-openai
- python312Packages.llama-index-node-parser-docling
- python312Packages.llama-index-readers-database
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-json
- python312Packages.llama-index-readers-llama-parse
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-twitter
- python312Packages.llama-index-readers-txtai
- python312Packages.llama-index-readers-weather
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-google
- python312Packages.llama-index-vector-stores-milvus
- python312Packages.llama-index-vector-stores-qdrant
- python312Packages.llama-parse
- python312Packages.moviepy
- python312Packages.mpv
- python312Packages.skrl
- python312Packages.spacy
- python312Packages.spacy-curated-transformers
- python312Packages.spacy-loggers
- python312Packages.spacy-lookups-data
- python312Packages.spacy-transformers
- python312Packages.textacy
- python312Packages.textnets
- python312Packages.tubeup
- python312Packages.wandb
- python312Packages.yark
- python312Packages.yt-dlp
- python312Packages.yt-dlp-light
- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.bsuite
- python313Packages.fastai
- python313Packages.gym
- python313Packages.k-diffusion
- python313Packages.llama-cloud-services
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-core
- python313Packages.llama-index-embeddings-gemini
- python313Packages.llama-index-embeddings-google
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-indices-managed-llama-cloud
- python313Packages.llama-index-legacy
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-multi-modal-llms-openai
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-llama-parse
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-parse
- python313Packages.moviepy
- python313Packages.mpv
- python313Packages.skrl
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-loggers
- python313Packages.spacy-lookups-data
- python313Packages.spacy-transformers
- python313Packages.textacy
- python313Packages.textnets
- python313Packages.tubeup
- python313Packages.wandb
- python313Packages.yark
- yt-dlp (python313Packages.yt-dlp)
- yt-dlp-light (python313Packages.yt-dlp-light)
- radio-cli
- shira
- somafm-cli
- spotdl
- subtitleedit
- szurubooru.server
- tomato-c
- video-downloader
- wtwitch
- yewtube
- youtube-tui
- ytcc
- ytdl-sub
- ytdownloader
- ytfzf
- ytmdl
- ytui-music

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- gpodder
- pinchflat
- switchfin

  :white_check_mark: 155 packages built:

- aider-chat-full
- aider-chat-with-help
- ani-cli
- auto-editor
- backgroundremover
- botamusique
- catt
- cplay-ng
- curseradio
- dmlive
- dra-cla
- ff2mpv
- ff2mpv-go
- gallery-dl
- gonic
- gophertube
- gtk-pipe-viewer
- hydrus
- invidtui
- jellyfin-mpv-shim
- jellyfin-tui
- jellytui
- kodiPackages.sendtokodi
- moodle-dl
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- mov-cli
- mpv
- mpvScripts.mpv-playlistmanager
- parrot
- persepolis
- pipe-viewer
- previewqt
- python312Packages.baselines
- python312Packages.bgutil-ytdlp-pot-provider
- python312Packages.bsuite
- python312Packages.fastai
- python312Packages.gym
- python312Packages.k-diffusion
- python312Packages.llama-cloud-services
- python312Packages.llama-index
- python312Packages.llama-index-cli
- python312Packages.llama-index-core
- python312Packages.llama-index-embeddings-gemini
- python312Packages.llama-index-embeddings-google
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-ollama
- python312Packages.llama-index-embeddings-openai
- python312Packages.llama-index-graph-stores-nebula
- python312Packages.llama-index-graph-stores-neo4j
- python312Packages.llama-index-graph-stores-neptune
- python312Packages.llama-index-indices-managed-llama-cloud
- python312Packages.llama-index-legacy
- python312Packages.llama-index-llms-ollama
- python312Packages.llama-index-llms-openai
- python312Packages.llama-index-llms-openai-like
- python312Packages.llama-index-multi-modal-llms-openai
- python312Packages.llama-index-node-parser-docling
- python312Packages.llama-index-readers-database
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-json
- python312Packages.llama-index-readers-llama-parse
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-twitter
- python312Packages.llama-index-readers-txtai
- python312Packages.llama-index-readers-weather
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-google
- python312Packages.llama-index-vector-stores-milvus
- python312Packages.llama-index-vector-stores-qdrant
- python312Packages.llama-parse
- python312Packages.moviepy
- python312Packages.mpv
- python312Packages.skrl
- python312Packages.spacy
- python312Packages.spacy-curated-transformers
- python312Packages.spacy-loggers
- python312Packages.spacy-lookups-data
- python312Packages.spacy-transformers
- python312Packages.textacy
- python312Packages.textnets
- python312Packages.tubeup
- python312Packages.wandb
- python312Packages.yark
- python312Packages.yt-dlp
- python312Packages.yt-dlp-light
- python313Packages.baselines
- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.bsuite
- python313Packages.fastai
- python313Packages.gym
- python313Packages.k-diffusion
- python313Packages.llama-cloud-services
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-core
- python313Packages.llama-index-embeddings-gemini
- python313Packages.llama-index-embeddings-google
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-indices-managed-llama-cloud
- python313Packages.llama-index-legacy
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-multi-modal-llms-openai
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-llama-parse
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-parse
- python313Packages.moviepy
- python313Packages.mpv
- python313Packages.skrl
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-loggers
- python313Packages.spacy-lookups-data
- python313Packages.spacy-transformers
- python313Packages.textacy
- python313Packages.textnets
- python313Packages.tubeup
- python313Packages.wandb
- python313Packages.yark
- yt-dlp (python313Packages.yt-dlp)
- yt-dlp-light (python313Packages.yt-dlp-light)
- radio-cli
- shira
- somafm-cli
- spotdl
- subtitleedit
- szurubooru.server
- tomato-c
- tts
- video-downloader
- wtwitch
- yewtube
- youtube-tui
- ytcc
- ytdl-sub
- ytdownloader
- ytfzf
- ytmdl
- ytui-music

---

python312Packages.lerobot
<pre>adding &#x27;lerobot/utils/visualization_utils.py&#x27;
adding &#x27;lerobot-0.4.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;lerobot-0.4.0.dist-info/METADATA&#x27;
adding &#x27;lerobot-0.4.0.dist-info/WHEEL&#x27;
adding &#x27;lerobot-0.4.0.dist-info/entry_points.txt&#x27;
adding &#x27;lerobot-0.4.0.dist-info/top_level.txt&#x27;
adding &#x27;lerobot-0.4.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built lerobot-0.4.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/lerobot-0.4.0...OK
Repacking wheel as ./lerobot-0.4.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for lerobot-0.4.0-py3-none-any.whl
  - wandb&lt;0.22.0,&gt;=0.20.0 not satisfied by version 0.25.0</pre>

---

python312Packages.lerobot
<pre>adding &#x27;lerobot/utils/utils.py&#x27;
adding &#x27;lerobot/utils/visualization_utils.py&#x27;
adding &#x27;lerobot-0.4.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;lerobot-0.4.0.dist-info/METADATA&#x27;
adding &#x27;lerobot-0.4.0.dist-info/WHEEL&#x27;
adding &#x27;lerobot-0.4.0.dist-info/entry_points.txt&#x27;
adding &#x27;lerobot-0.4.0.dist-info/top_level.txt&#x27;
adding &#x27;lerobot-0.4.0.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built lerobot-0.4.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/lerobot-0.4.0...OK
Repacking wheel as ./lerobot-0.4.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for lerobot-0.4.0-py3-none-any.whl
  - wandb&lt;0.22.0,&gt;=0.20.0 not satisfied by version 0.25.0</pre>

---

Error logs: `x86_64-darwin`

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

/nix/store/pfmg5sj5p9474vlmgaw4r43rpg24nb40-python3.13-werkzeug-3.1.4/lib/python3.13/site-packages/werkzeug/serving.py:782: SystemExit
---------------------------- Captured stderr setup -----------------------------
Operation not permitted
=========================== short test summary info ============================
ERROR tests/test_feedcore.py::test_easy - SystemExit: 1
ERROR tests/test_feedcore.py::test_redirect - SystemExit: 1
ERROR tests/test_feedcore.py::test_redirect_loop - SystemExit: 1
ERROR tests/test_feedcore.py::test_temporary_error_retry - SystemExit: 1
============================== 4 errors in 0.29s ===============================</pre>

pinchflat
<pre>Running phase: unpackPhase
unpacking source archive /nix/store/0g0xx03cs05kghng16r4bl5wnr2689wy-source
source root is source
Running phase: patchPhase
Running phase: configurePhase
** (Mix) failed to open a TCP socket while acquiring a lock, reason: :eperm</pre>

switchfin
<pre> 24322 | inline nlohmann::json::json_pointer operator &quot;&quot; _json_pointer(const char* s, std::size_t n)
       |                                     ~~~~~~~~~~~~^~~~~~~~~~~~~
       |                                     operator&quot;&quot;_json_pointer
/nix/var/nix/builds/nix-97599-3844522815/source/library/borealis/library/include/borealis/extern/nlohmann/json.hpp:24386:58: warning: identifier &#x27;_json&#x27; preceded by whitespace in a literal operator declaration is deprecated [-Wdeprecated-literal-operator]
 24386 |     using nlohmann::literals::json_literals::operator &quot;&quot; _json; // NOLINT(misc-unused-using-decls,google-global-names-in-headers)
       |                                              ~~~~~~~~~~~~^~~~~
       |                                              operator&quot;&quot;_json
/nix/var/nix/builds/nix-97599-3844522815/source/library/borealis/library/include/borealis/extern/nlohmann/json.hpp:24387:58: warning: identifier &#x27;_json_pointer&#x27; preceded by whitespace in a literal operator declaration is deprecated [-Wdeprecated-literal-operator]
 24387 |     using nlohmann::literals::json_literals::operator &quot;&quot; _json_pointer; //NOLINT(misc-unused-using-decls,google-global-names-in-headers)
       |                                              ~~~~~~~~~~~~^~~~~~~~~~~~~
       |                                              operator&quot;&quot;_json_pointer
6 warnings generated.
Copying OS X content Switchfin.app/Contents/Resources/app.icns
6 warnings generated.
[100%] Linking CXX executable Switchfin.app/Contents/MacOS/Switchfin
ld: library not found for -lstdc++fs
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [CMakeFiles/Switchfin.dir/build.make:1171: Switchfin.app/Contents/MacOS/Switchfin] Error 1
make[1]: *** [CMakeFiles/Makefile2:238: CMakeFiles/Switchfin.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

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

/nix/store/5b3pna5l0d605nhhrxf4s2r3zalzz705-python3.13-werkzeug-3.1.4/lib/python3.13/site-packages/werkzeug/serving.py:782: SystemExit
---------------------------- Captured stderr setup -----------------------------
Operation not permitted
=========================== short test summary info ============================
ERROR tests/test_feedcore.py::test_easy - SystemExit: 1
ERROR tests/test_feedcore.py::test_redirect - SystemExit: 1
ERROR tests/test_feedcore.py::test_redirect_loop - SystemExit: 1
ERROR tests/test_feedcore.py::test_temporary_error_retry - SystemExit: 1
============================== 4 errors in 0.19s ===============================</pre>

pinchflat
<pre>Running phase: unpackPhase
unpacking source archive /nix/store/0g0xx03cs05kghng16r4bl5wnr2689wy-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
** (Mix) failed to open a TCP socket while acquiring a lock, reason: :eperm</pre>

switchfin
<pre> 24322 | inline nlohmann::json::json_pointer operator &quot;&quot; _json_pointer(const char* s, std::size_t n)
       |                                     ~~~~~~~~~~~~^~~~~~~~~~~~~
       |                                     operator&quot;&quot;_json_pointer
/nix/var/nix/builds/nix-96488-638339892/source/library/borealis/library/include/borealis/extern/nlohmann/json.hpp:24386:58: warning: identifier &#x27;_json&#x27; preceded by whitespace in a literal operator declaration is deprecated [-Wdeprecated-literal-operator]
 24386 |     using nlohmann::literals::json_literals::operator &quot;&quot; _json; // NOLINT(misc-unused-using-decls,google-global-names-in-headers)
       |                                              ~~~~~~~~~~~~^~~~~
       |                                              operator&quot;&quot;_json
/nix/var/nix/builds/nix-96488-638339892/source/library/borealis/library/include/borealis/extern/nlohmann/json.hpp:24387:58: warning: identifier &#x27;_json_pointer&#x27; preceded by whitespace in a literal operator declaration is deprecated [-Wdeprecated-literal-operator]
 24387 |     using nlohmann::literals::json_literals::operator &quot;&quot; _json_pointer; //NOLINT(misc-unused-using-decls,google-global-names-in-headers)
       |                                              ~~~~~~~~~~~~^~~~~~~~~~~~~
       |                                              operator&quot;&quot;_json_pointer
6 warnings generated.
Copying OS X content Switchfin.app/Contents/Resources/app.icns
6 warnings generated.
[100%] Linking CXX executable Switchfin.app/Contents/MacOS/Switchfin
ld: library not found for -lstdc++fs
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [CMakeFiles/Switchfin.dir/build.make:1171: Switchfin.app/Contents/MacOS/Switchfin] Error 1
make[1]: *** [CMakeFiles/Makefile2:238: CMakeFiles/Switchfin.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
