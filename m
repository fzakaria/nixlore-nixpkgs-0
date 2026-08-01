From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.testcontainers: 4.14.2 -> 4.15.0
Date: Sat, 01 Aug 2026 10:53:08 +0000
Message-ID: <547920.c5151106618@nixpkgs.nixlore.dev>
In-Reply-To: <547920@nixpkgs.nixlore.dev>
References: <547920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547920#issuecomment-5151106618
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 547920`
Commit: `264a4327eca7546a1164b6b8f850f8ef9725a919`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- netbox_4_4
- python313Packages.kserve
- python313Packages.torchrl
- python313Packages.vllm

  :x: 20 packages failed to build:

- crewai
- garmin-grafana
- minitube
- mistral-vibe
- netboxPlugins.netbox-custom-objects
- owocr
- python313Packages.apache-beam
- python313Packages.clu
- python313Packages.crewai
- python313Packages.daft
- python313Packages.dm-sonnet
- python313Packages.mlcroissant
- python313Packages.tensorflow-datasets
- python313Packages.trino-python-client
- python314Packages.apache-beam
- python314Packages.crewai
- python314Packages.daft
- python314Packages.trino-python-client
- vectorcode
- vimPlugins.vectorcode-nvim

  :white_check_mark: 308 packages built:

- adl
- ani-cli
- atopile
- auto-editor
- bambuddy
- bandcampsync
- beanprice
- bilibili-tui
- bluebubbles
- cai
- castero
- catt
- celluloid
- cgt-calc
- cine
- clapper
- clapper-enhancers
- cliamp
- cplay-ng
- curseradio
- delfin
- dmlive
- dra-cla
- fava-investor
- ff2mpv
- ff2mpv-go
- gallery-dl
- garmindb
- glitchtip
- gonic
- gophertube
- gpodder
- gtk-pipe-viewer
- ha-mcp
- haruna
- home-assistant-custom-components.garmin_connect
- home-assistant-custom-components.waste_collection_schedule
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
- komikku
- kopuz
- langgraph-cli
- lasuite-docs
- lean-lsp-mcp
- linux-wallpaperengine
- liquidsoap
- litellm
- litestar
- lollypop
- losange
- maigret
- markitdown-mcp
- mcp-nixos
- mcp-proxy
- mcp-server-fetch
- mcp-server-git
- mcp-server-time
- mealie
- memento
- minimax-coding-plan-mcp
- minimax-mcp
- mkchromecast
- mlflow-server
- monophony
- moodle-dl
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- mov-cli
- mpc-qt
- mpv
- mpv-handler
- mpvScripts.mpv-playlistmanager
- mpvpaper
- music-assistant
- netbox (netbox_4_5)
- netboxPlugins.netbox-attachments (python314Packages.netbox-attachments)
- netboxPlugins.netbox-bgp (python314Packages.netbox-bgp)
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-contract (python314Packages.netbox-contract)
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-documents (python314Packages.netbox-documents)
- netboxPlugins.netbox-floorplan-plugin (python314Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-interface-synchronization (python314Packages.netbox-interface-synchronization)
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-napalm-plugin (python314Packages.netbox-napalm-plugin)
- netboxPlugins.netbox-plugin-prometheus-sd (python314Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-qrcode (python314Packages.netbox-qrcode)
- netboxPlugins.netbox-reorder-rack (python314Packages.netbox-reorder-rack)
- netboxPlugins.netbox-routing (python314Packages.netbox-routing)
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-topology-views (python314Packages.netbox-topology-views)
- open-webui
- oterm
- parabolic
- parrot
- pdf-mcp
- pentestgpt
- persepolis
- photoqt
- pinchflat
- pipe-viewer
- pipeline
- plex-mpv-shim
- powerview
- previewqt
- python313Packages.a2a-sdk
- python313Packages.aiohomeconnect
- python313Packages.atopile
- python313Packages.beets-ytimport
- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.claude-agent-sdk
- python313Packages.cross-web
- python313Packages.curl-cffi
- python313Packages.databricks-sdk
- python313Packages.datastar-py
- python313Packages.django-mcp-server
- python313Packages.fastapi-mcp
- python313Packages.fastmcp
- python313Packages.fava-investor
- python313Packages.garminconnect
- python313Packages.gradio
- python313Packages.ha-garmin
- python313Packages.httpx-curl-cffi
- python313Packages.httpx-sse
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-aws
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-classic
- python313Packages.langchain-community
- python313Packages.langchain-deepseek
- python313Packages.langchain-mistralai
- python313Packages.langchain-mongodb
- python313Packages.langchain-openai
- python313Packages.langchain-xai
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-cli
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-sdk
- python313Packages.langgraph-store-mongodb
- python313Packages.litestar
- python313Packages.llm-grok
- python313Packages.llm-mistral
- python313Packages.mcp
- python313Packages.mcpadapt
- python313Packages.mistralai
- python313Packages.mlflow
- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.mpv
- python313Packages.netbox-bgp
- python313Packages.netbox-documents
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-qrcode
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-routing
- python313Packages.openai-agents
- python313Packages.openinference-instrumentation-claude-agent-sdk
- python313Packages.outlines
- python313Packages.pylitterbot
- python313Packages.sagemaker-mlflow
- python313Packages.semgrep
- python313Packages.smolagents
- python313Packages.soundcloud-v2
- python313Packages.sse-starlette
- python313Packages.strawberry-graphql
- python313Packages.strawberry-graphql-django
- python313Packages.testcontainers
- python313Packages.tubeup
- python313Packages.txtai
- python313Packages.weaviate-client
- python313Packages.whispers
- python313Packages.withings-sync
- python313Packages.yark
- python313Packages.yfinance
- python313Packages.yt-dlp
- python313Packages.yt-dlp-light
- python314Packages.a2a-sdk
- python314Packages.aiohomeconnect
- python314Packages.atopile
- python314Packages.beets-ytimport
- python314Packages.bgutil-ytdlp-pot-provider
- python314Packages.claude-agent-sdk
- python314Packages.cross-web
- python314Packages.curl-cffi
- python314Packages.databricks-sdk
- python314Packages.datastar-py
- python314Packages.django-mcp-server
- python314Packages.fastapi-mcp
- python314Packages.fastmcp
- python314Packages.fava-investor
- python314Packages.garminconnect
- python314Packages.gradio
- python314Packages.ha-garmin
- python314Packages.httpx-curl-cffi
- python314Packages.httpx-sse
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-aws
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-classic
- python314Packages.langchain-community
- python314Packages.langchain-deepseek
- python314Packages.langchain-mistralai
- python314Packages.langchain-mongodb
- python314Packages.langchain-openai
- python314Packages.langchain-xai
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-cli
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-sdk
- python314Packages.langgraph-store-mongodb
- python314Packages.litestar
- python314Packages.llm-grok
- python314Packages.llm-mistral
- python314Packages.mcp
- python314Packages.mcpadapt
- python314Packages.mistralai
- python314Packages.mlflow
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.mpv
- python314Packages.openai-agents
- python314Packages.openinference-instrumentation-claude-agent-sdk
- python314Packages.pylitterbot
- python314Packages.sagemaker-mlflow
- semgrep (python314Packages.semgrep)
- python314Packages.smolagents
- python314Packages.soundcloud-v2
- python314Packages.sse-starlette
- python314Packages.strawberry-graphql
- python314Packages.strawberry-graphql-django
- python314Packages.testcontainers
- python314Packages.tubeup
- python314Packages.txtai
- python314Packages.weaviate-client
- python314Packages.whispers
- python314Packages.withings-sync
- python314Packages.yark
- python314Packages.yfinance
- python314Packages.yt-dlp
- python314Packages.yt-dlp-light
- pytr
- qimgv
- qtgreet
- radiance-vj
- radio-cli
- radioboat
- rembg
- route-detect
- scdl
- sharedown
- shira
- simple-live-app
- somafm-cli
- spotdl
- stremio-linux-shell
- subtitleedit
- svp
- swaggerhole
- switchfin
- szurubooru.server
- tartube-yt-dlp
- tests.home-assistant-components.home_connect
- tests.home-assistant-components.litterrobot
- tests.home-assistant-components.mcp
- tests.home-assistant-components.mcp_server
- tests.home-assistant-components.media_extractor
- tomato-c
- tuba
- varia
- vidcutter
- video-downloader
- vrcvideocacher
- whispers
- wtwitch
- yewtube
- youtube-tui
- yt-dlp
- yt-dlp-light
- ytcc
- ytdl-sub
- ytdownloader
- ytfzf
- ytmdl
- ytui-music

---
### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- netbox_4_4
- python313Packages.kserve
- python313Packages.torchrl
- python313Packages.vllm

  :x: 24 packages failed to build:

- crewai
- garmin-grafana
- litellm
- minitube
- music-assistant
- netboxPlugins.netbox-custom-objects
- owocr
- python313Packages.apache-beam
- python313Packages.crewai
- python313Packages.daft
- python313Packages.mlcroissant
- python313Packages.semgrep
- python313Packages.trino-python-client
- python313Packages.whispers
- python314Packages.a2a-sdk
- python314Packages.apache-beam
- python314Packages.crewai
- python314Packages.daft
- semgrep (python314Packages.semgrep)
- python314Packages.trino-python-client
- python314Packages.whispers
- route-detect
- swaggerhole
- whispers

  :white_check_mark: 296 packages built:

- adl
- ani-cli
- atopile
- auto-editor
- bambuddy
- bandcampsync
- beanprice
- bilibili-tui
- bluebubbles
- cai
- castero
- catt
- celluloid
- cgt-calc
- cine
- clapper
- clapper-enhancers
- cliamp
- cplay-ng
- curseradio
- delfin
- dmlive
- dra-cla
- fava-investor
- ff2mpv
- ff2mpv-go
- gallery-dl
- garmindb
- glitchtip
- gonic
- gophertube
- gpodder
- gtk-pipe-viewer
- ha-mcp
- haruna
- home-assistant-custom-components.garmin_connect
- home-assistant-custom-components.waste_collection_schedule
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
- komikku
- kopuz
- langgraph-cli
- lasuite-docs
- lean-lsp-mcp
- liquidsoap
- litestar
- lollypop
- losange
- maigret
- markitdown-mcp
- mcp-nixos
- mcp-proxy
- mcp-server-fetch
- mcp-server-git
- mcp-server-time
- mealie
- memento
- minimax-coding-plan-mcp
- minimax-mcp
- mistral-vibe
- mkchromecast
- mlflow-server
- monophony
- moodle-dl
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- mov-cli
- mpc-qt
- mpv
- mpv-handler
- mpvScripts.mpv-playlistmanager
- mpvpaper
- netbox (netbox_4_5)
- netboxPlugins.netbox-attachments (python314Packages.netbox-attachments)
- netboxPlugins.netbox-bgp (python314Packages.netbox-bgp)
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-contract (python314Packages.netbox-contract)
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-documents (python314Packages.netbox-documents)
- netboxPlugins.netbox-floorplan-plugin (python314Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-interface-synchronization (python314Packages.netbox-interface-synchronization)
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-napalm-plugin (python314Packages.netbox-napalm-plugin)
- netboxPlugins.netbox-plugin-prometheus-sd (python314Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-qrcode (python314Packages.netbox-qrcode)
- netboxPlugins.netbox-reorder-rack (python314Packages.netbox-reorder-rack)
- netboxPlugins.netbox-routing (python314Packages.netbox-routing)
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-topology-views (python314Packages.netbox-topology-views)
- open-webui
- oterm
- parabolic
- parrot
- pdf-mcp
- pentestgpt
- persepolis
- photoqt
- pinchflat
- pipe-viewer
- pipeline
- plex-mpv-shim
- powerview
- previewqt
- python313Packages.a2a-sdk
- python313Packages.aiohomeconnect
- python313Packages.atopile
- python313Packages.beets-ytimport
- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.claude-agent-sdk
- python313Packages.cross-web
- python313Packages.curl-cffi
- python313Packages.databricks-sdk
- python313Packages.datastar-py
- python313Packages.django-mcp-server
- python313Packages.fastapi-mcp
- python313Packages.fastmcp
- python313Packages.fava-investor
- python313Packages.garminconnect
- python313Packages.gradio
- python313Packages.ha-garmin
- python313Packages.httpx-curl-cffi
- python313Packages.httpx-sse
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-aws
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-classic
- python313Packages.langchain-community
- python313Packages.langchain-deepseek
- python313Packages.langchain-mistralai
- python313Packages.langchain-mongodb
- python313Packages.langchain-openai
- python313Packages.langchain-xai
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-cli
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-sdk
- python313Packages.langgraph-store-mongodb
- python313Packages.litestar
- python313Packages.llm-grok
- python313Packages.llm-mistral
- python313Packages.mcp
- python313Packages.mcpadapt
- python313Packages.mistralai
- python313Packages.mlflow
- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.mpv
- python313Packages.netbox-bgp
- python313Packages.netbox-documents
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-qrcode
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-routing
- python313Packages.openai-agents
- python313Packages.openinference-instrumentation-claude-agent-sdk
- python313Packages.outlines
- python313Packages.pylitterbot
- python313Packages.sagemaker-mlflow
- python313Packages.smolagents
- python313Packages.soundcloud-v2
- python313Packages.sse-starlette
- python313Packages.strawberry-graphql
- python313Packages.strawberry-graphql-django
- python313Packages.testcontainers
- python313Packages.tubeup
- python313Packages.txtai
- python313Packages.weaviate-client
- python313Packages.withings-sync
- python313Packages.yark
- python313Packages.yfinance
- python313Packages.yt-dlp
- python313Packages.yt-dlp-light
- python314Packages.aiohomeconnect
- python314Packages.atopile
- python314Packages.beets-ytimport
- python314Packages.bgutil-ytdlp-pot-provider
- python314Packages.claude-agent-sdk
- python314Packages.cross-web
- python314Packages.curl-cffi
- python314Packages.databricks-sdk
- python314Packages.datastar-py
- python314Packages.django-mcp-server
- python314Packages.fastapi-mcp
- python314Packages.fastmcp
- python314Packages.fava-investor
- python314Packages.garminconnect
- python314Packages.gradio
- python314Packages.ha-garmin
- python314Packages.httpx-curl-cffi
- python314Packages.httpx-sse
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-aws
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-classic
- python314Packages.langchain-community
- python314Packages.langchain-deepseek
- python314Packages.langchain-mistralai
- python314Packages.langchain-mongodb
- python314Packages.langchain-openai
- python314Packages.langchain-xai
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-cli
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-sdk
- python314Packages.langgraph-store-mongodb
- python314Packages.litestar
- python314Packages.llm-grok
- python314Packages.llm-mistral
- python314Packages.mcp
- python314Packages.mcpadapt
- python314Packages.mistralai
- python314Packages.mlflow
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.mpv
- python314Packages.openai-agents
- python314Packages.openinference-instrumentation-claude-agent-sdk
- python314Packages.pylitterbot
- python314Packages.sagemaker-mlflow
- python314Packages.smolagents
- python314Packages.soundcloud-v2
- python314Packages.sse-starlette
- python314Packages.strawberry-graphql
- python314Packages.strawberry-graphql-django
- python314Packages.testcontainers
- python314Packages.tubeup
- python314Packages.txtai
- python314Packages.weaviate-client
- python314Packages.withings-sync
- python314Packages.yark
- python314Packages.yfinance
- python314Packages.yt-dlp
- python314Packages.yt-dlp-light
- pytr
- qimgv
- qtgreet
- radiance-vj
- radio-cli
- radioboat
- rembg
- scdl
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
- tests.home-assistant-components.home_connect
- tests.home-assistant-components.litterrobot
- tests.home-assistant-components.mcp
- tests.home-assistant-components.mcp_server
- tests.home-assistant-components.media_extractor
- tomato-c
- tuba
- varia
- vidcutter
- video-downloader
- wtwitch
- yewtube
- youtube-tui
- yt-dlp
- yt-dlp-light
- ytcc
- ytdl-sub
- ytdownloader
- ytfzf
- ytmdl
- ytui-music

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 46 packages failed to build:

- cgt-calc
- gpodder
- hydrus
- litellm
- mkchromecast
- netbox (netbox_4_5)
- netboxPlugins.netbox-bgp (python314Packages.netbox-bgp)
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-documents (python314Packages.netbox-documents)
- netboxPlugins.netbox-floorplan-plugin (python314Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-plugin-prometheus-sd (python314Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-reorder-rack (python314Packages.netbox-reorder-rack)
- netboxPlugins.netbox-routing (python314Packages.netbox-routing)
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- previewqt
- python313Packages.a2a-sdk
- python313Packages.apache-beam
- python313Packages.cross-web
- python313Packages.datastar-py
- python313Packages.mlcroissant
- python313Packages.mpv
- python313Packages.netbox-bgp
- python313Packages.netbox-documents
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-routing
- python313Packages.pylitterbot
- python313Packages.strawberry-graphql
- python313Packages.strawberry-graphql-django
- python313Packages.trino-python-client
- python314Packages.a2a-sdk
- python314Packages.apache-beam
- python314Packages.cross-web
- python314Packages.datastar-py
- python314Packages.mpv
- python314Packages.pylitterbot
- python314Packages.strawberry-graphql
- python314Packages.strawberry-graphql-django
- python314Packages.trino-python-client
- spotdl
- switchfin

  :white_check_mark: 200 packages built:

- ani-cli
- auto-editor
- bambuddy
- bandcampsync
- beanprice
- bilibili-tui
- cai
- catt
- cliamp
- cplay-ng
- curseradio
- dmlive
- dra-cla
- fava-investor
- ff2mpv
- ff2mpv-go
- gallery-dl
- garmindb
- gonic
- gophertube
- gtk-pipe-viewer
- ha-mcp
- invidtui
- jellyfin-tui
- jellytui
- jftui
- kodiPackages.sendtokodi
- langgraph-cli
- lean-lsp-mcp
- litestar
- markitdown-mcp
- mcp-nixos
- mcp-proxy
- mcp-server-fetch
- mcp-server-git
- mcp-server-time
- mealie
- minimax-coding-plan-mcp
- minimax-mcp
- mistral-vibe
- mlflow-server
- moodle-dl
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- mov-cli
- mpv
- mpvScripts.mpv-playlistmanager
- oterm
- parrot
- pdf-mcp
- pentestgpt
- persepolis
- pinchflat
- pipe-viewer
- powerview
- python313Packages.aiohomeconnect
- python313Packages.beets-ytimport
- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.claude-agent-sdk
- python313Packages.curl-cffi
- python313Packages.databricks-sdk
- python313Packages.django-mcp-server
- python313Packages.fastapi-mcp
- python313Packages.fastmcp
- python313Packages.fava-investor
- python313Packages.garminconnect
- python313Packages.gradio
- python313Packages.ha-garmin
- python313Packages.httpx-curl-cffi
- python313Packages.httpx-sse
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-aws
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-classic
- python313Packages.langchain-community
- python313Packages.langchain-deepseek
- python313Packages.langchain-mistralai
- python313Packages.langchain-mongodb
- python313Packages.langchain-openai
- python313Packages.langchain-xai
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-cli
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-sdk
- python313Packages.langgraph-store-mongodb
- python313Packages.litestar
- python313Packages.llm-grok
- python313Packages.llm-mistral
- python313Packages.mcp
- python313Packages.mcpadapt
- python313Packages.mistralai
- python313Packages.mlflow
- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.openai-agents
- python313Packages.openinference-instrumentation-claude-agent-sdk
- python313Packages.outlines
- python313Packages.sagemaker-mlflow
- python313Packages.semgrep
- python313Packages.smolagents
- python313Packages.soundcloud-v2
- python313Packages.sse-starlette
- python313Packages.testcontainers
- python313Packages.tubeup
- python313Packages.weaviate-client
- python313Packages.whispers
- python313Packages.withings-sync
- python313Packages.yark
- python313Packages.yfinance
- python313Packages.yt-dlp
- python313Packages.yt-dlp-light
- python314Packages.aiohomeconnect
- python314Packages.beets-ytimport
- python314Packages.bgutil-ytdlp-pot-provider
- python314Packages.claude-agent-sdk
- python314Packages.curl-cffi
- python314Packages.databricks-sdk
- python314Packages.django-mcp-server
- python314Packages.fastapi-mcp
- python314Packages.fastmcp
- python314Packages.fava-investor
- python314Packages.garminconnect
- python314Packages.gradio
- python314Packages.ha-garmin
- python314Packages.httpx-curl-cffi
- python314Packages.httpx-sse
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-aws
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-classic
- python314Packages.langchain-community
- python314Packages.langchain-deepseek
- python314Packages.langchain-mistralai
- python314Packages.langchain-mongodb
- python314Packages.langchain-openai
- python314Packages.langchain-xai
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-cli
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-sdk
- python314Packages.langgraph-store-mongodb
- python314Packages.litestar
- python314Packages.llm-grok
- python314Packages.llm-mistral
- python314Packages.mcp
- python314Packages.mcpadapt
- python314Packages.mistralai
- python314Packages.mlflow
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.openai-agents
- python314Packages.openinference-instrumentation-claude-agent-sdk
- python314Packages.sagemaker-mlflow
- semgrep (python314Packages.semgrep)
- python314Packages.smolagents
- python314Packages.soundcloud-v2
- python314Packages.sse-starlette
- python314Packages.testcontainers
- python314Packages.tubeup
- python314Packages.weaviate-client
- python314Packages.whispers
- python314Packages.withings-sync
- python314Packages.yark
- python314Packages.yfinance
- python314Packages.yt-dlp
- python314Packages.yt-dlp-light
- pytr
- radio-cli
- radioboat
- rembg
- route-detect
- scdl
- shira
- somafm-cli
- subtitleedit
- swaggerhole
- szurubooru.server
- tomato-c
- video-downloader
- whispers
- wtwitch
- yewtube
- youtube-tui
- yt-dlp
- yt-dlp-light
- ytcc
- ytdl-sub
- ytdownloader
- ytfzf
- ytmdl
- ytui-music

---

Error logs: `x86_64-linux`

garmin-grafana
<pre>shrinking RPATHs of ELF executables and libraries in /nix/store/jhldf2wvl18r3arp9ka2xwg0bs23p9vn-python3.14-garmin-grafana-0.5.0-dist
checking for references to /build/ in /nix/store/jhldf2wvl18r3arp9ka2xwg0bs23p9vn-python3.14-garmin-grafana-0.5.0-dist...
patching script interpreter paths in /nix/store/jhldf2wvl18r3arp9ka2xwg0bs23p9vn-python3.14-garmin-grafana-0.5.0-dist
Rewriting #!/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/bin/python3.14 to #!/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6
wrapping `/nix/store/7ihk69y0yz0k767swny69jaa6q4j5ysq-python3.14-garmin-grafana-0.5.0/bin/garmin-fetch&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
The &#x27;garmin-grafana&#x27; derivation has version &#x27;0.5.0&#x27; but .dist-info/METADATA specifies version &#x27;0.3.0&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

minitube
<pre>                 from /nix/store/pnzq8phvychvwpf15zphdhi367gy87d8-qtbase-6.11.1/include/QtGui/qpointingdevice.h:9,
                 from /nix/store/pnzq8phvychvwpf15zphdhi367gy87d8-qtbase-6.11.1/include/QtGui/qeventpoint.h:9,
                 from /nix/store/pnzq8phvychvwpf15zphdhi367gy87d8-qtbase-6.11.1/include/QtGui/qevent.h:20,
                 from /nix/store/pnzq8phvychvwpf15zphdhi367gy87d8-qtbase-6.11.1/include/QtGui/qtextlayout.h:7,
                 from /nix/store/pnzq8phvychvwpf15zphdhi367gy87d8-qtbase-6.11.1/include/QtGui/qabstracttextdocumentlayout.h:9,
                 from /nix/store/pnzq8phvychvwpf15zphdhi367gy87d8-qtbase-6.11.1/include/QtGui/QtGui:6,
                 from /nix/store/pnzq8phvychvwpf15zphdhi367gy87d8-qtbase-6.11.1/include/QtWidgets/QtWidgetsDepends:4,
                 from /nix/store/pnzq8phvychvwpf15zphdhi367gy87d8-qtbase-6.11.1/include/QtWidgets/QtWidgets:3,
                 from src/sharetoolbar.h:4,
                 from src/sharetoolbar.cpp:1:
/nix/store/pnzq8phvychvwpf15zphdhi367gy87d8-qtbase-6.11.1/include/QtGui/qguiapplication.h:161:89: note: declared here
  161 |     QT_DEPRECATED_VERSION_X_6_0(&quot;Handle QEvent::ApplicationPaletteChange instead&quot;) void paletteChanged(const QPalette &amp;pal);
      |                                                                                         ^~~~~~~~~~~~~~
lib/qt-reusable-widgets/iconutils.h: In static member function &#x27;static void IconUtils::setIcon(T*, const char*)&#x27;:
lib/qt-reusable-widgets/iconutils.h:23:46: warning: &#x27;void QGuiApplication::paletteChanged(const QPalette&amp;)&#x27; is deprecated: Handle QEvent::ApplicationPaletteChange instead [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
   23 |         obj-&gt;connect(qApp, &amp;QGuiApplication::paletteChanged, obj, setObjIcon);
      |                                              ^~~~~~~~~~~~~~
/nix/store/pnzq8phvychvwpf15zphdhi367gy87d8-qtbase-6.11.1/include/QtGui/qguiapplication.h:161:89: note: declared here
  161 |     QT_DEPRECATED_VERSION_X_6_0(&quot;Handle QEvent::ApplicationPaletteChange instead&quot;) void paletteChanged(const QPalette &amp;pal);
      |                                                                                         ^~~~~~~~~~~~~~</pre>

mistral-vibe
<pre>  /build/source/vibe/cli/textual_ui/app.py:839: RuntimeWarning: coroutine &#x27;ConnectorAuthApp._refresh_connector&#x27; was never awaited
    gc.collect()
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================= slowest 10 durations =============================
24.59s call     tests/onboarding/test_ui_onboarding.py::test_ui_keeps_manual_flow_when_browser_sign_in_is_unsupported
20.81s call     tests/onboarding/test_ui_onboarding.py::test_ui_can_pick_a_theme_and_saves_selection
18.10s call     tests/onboarding/test_ui_onboarding.py::test_ui_browser_sign_in_falls_back_to_mistral_env_var_when_missing
16.34s call     tests/onboarding/test_ui_onboarding.py::test_ui_completes_browser_sign_in_and_retries_after_failure
15.78s call     tests/onboarding/test_ui_onboarding.py::test_ui_switches_to_manual_path_while_browser_sign_in_is_running
15.76s call     tests/onboarding/test_ui_onboarding.py::test_ui_allows_manual_path_when_browser_sign_in_is_supported
15.16s call     tests/test_ui_rewind.py::test_rewind_skips_command_messages
15.06s call     tests/onboarding/test_ui_onboarding.py::test_ui_copies_browser_sign_in_url
14.75s call     tests/onboarding/test_ui_onboarding.py::test_ui_copies_browser_sign_in_url_when_help_text_is_clicked
13.14s call     tests/onboarding/test_ui_onboarding.py::test_ui_copies_last_browser_sign_in_url_after_open_browser_failure
=========================== short test summary info ============================
FAILED tests/test_ui_rewind.py::test_rewind_skips_command_messages - AssertionError: Timed out waiting for UI state
===== 1 failed, 7921 passed, 15 skipped, 212 warnings in 673.20s (0:11:13) =====</pre>

netboxPlugins.netbox-custom-objects
<pre>Traceback (most recent call last):
  File &quot;/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py&quot;, line 407, in from_name
    return next(iter(cls.discover(name=name)))
StopIteration

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    from importlib.metadata import version; import sys; print(version(sys.argv[1]))
                                                              ~~~~~~~^^^^^^^^^^^^^
  File &quot;/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py&quot;, line 987, in version
    return distribution(distribution_name).version
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py&quot;, line 960, in distribution
    return Distribution.from_name(distribution_name)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py&quot;, line 409, in from_name
    raise PackageNotFoundError(name)
importlib.metadata.PackageNotFoundError: No package metadata was found for netbox-custom-objects</pre>

python313Packages.apache-beam
<pre>!!
  self._finalize_license_expression()
running egg_info
creating apache_beam.egg-info
writing apache_beam.egg-info/PKG-INFO
writing dependency_links to apache_beam.egg-info/dependency_links.txt
writing requirements to apache_beam.egg-info/requires.txt
writing top-level names to apache_beam.egg-info/top_level.txt
writing manifest file &#x27;apache_beam.egg-info/SOURCES.txt&#x27;
reading manifest file &#x27;apache_beam.egg-info/SOURCES.txt&#x27;
reading manifest template &#x27;MANIFEST.in&#x27;
warning: no files found matching &#x27;NOTICE&#x27;
warning: no files found matching &#x27;LICENSE&#x27;
warning: no files found matching &#x27;LICENSE.python&#x27;
writing manifest file &#x27;apache_beam.egg-info/SOURCES.txt&#x27;

ERROR Unmet dependencies (checked against /nix/store/hwxyyva16ymysk5i1jwpx307gdlimiqm-python3-3.13.14/bin/python3.13):
	numpy&lt;2.5.0,&gt;=1.14.3
		wanted: &lt;2.5.0,&gt;=1.14.3
		found: 2.5.1</pre>

python313Packages.daft
<pre>   Compiling daft-sql v0.7.14 (/build/source/src/daft-sql)
   Compiling daft-shuffles v0.7.14 (/build/source/src/daft-shuffles)
   Compiling daft-local-execution v0.7.14 (/build/source/src/daft-local-execution)
warning: `daft-logical-plan` (lib) generated 1 warning
   Compiling daft v0.7.14 (/build/source)
    Finished `release` profile [optimized] target(s) in 4m 55s
🚉 Overriding platform tag from _PYTHON_HOST_PLATFORM environment variable as linux_x86_64.
📦 Built wheel for abi3 Python ≥ 3.10 to /build/source/dist/daft-0.7.14-cp310-abi3-linux_x86_64.whl
/build/source/dist /build/source
Unpacking to: unpacked/daft-0.7.14...OK
Repacking wheel as ./daft-0.7.14-cp310-abi3-linux_x86_64.whl...OK
/build/source
Finished maturinBuildHook
buildPhase completed in 5 minutes 8 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for daft-0.7.14-cp310-abi3-linux_x86_64.whl
  - pyarrow&lt;24.0.0,&gt;=8.0.0 not satisfied by version 24.0.0
  - tqdm&lt;4.68.0 not satisfied by version 4.68.4</pre>

python313Packages.trino-python-client
<pre>Traceback (most recent call last):
  File &quot;/nix/store/hwxyyva16ymysk5i1jwpx307gdlimiqm-python3-3.13.14/lib/python3.13/importlib/metadata/__init__.py&quot;, line 407, in from_name
    return next(iter(cls.discover(name=name)))
StopIteration

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    from importlib.metadata import version; import sys; print(version(sys.argv[1]))
                                                              ~~~~~~~^^^^^^^^^^^^^
  File &quot;/nix/store/hwxyyva16ymysk5i1jwpx307gdlimiqm-python3-3.13.14/lib/python3.13/importlib/metadata/__init__.py&quot;, line 987, in version
    return distribution(distribution_name).version
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/hwxyyva16ymysk5i1jwpx307gdlimiqm-python3-3.13.14/lib/python3.13/importlib/metadata/__init__.py&quot;, line 960, in distribution
    return Distribution.from_name(distribution_name)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/hwxyyva16ymysk5i1jwpx307gdlimiqm-python3-3.13.14/lib/python3.13/importlib/metadata/__init__.py&quot;, line 409, in from_name
    raise PackageNotFoundError(name)
importlib.metadata.PackageNotFoundError: No package metadata was found for trino-python-client</pre>

python314Packages.apache-beam
<pre>!!
  self._finalize_license_expression()
running egg_info
creating apache_beam.egg-info
writing apache_beam.egg-info/PKG-INFO
writing dependency_links to apache_beam.egg-info/dependency_links.txt
writing requirements to apache_beam.egg-info/requires.txt
writing top-level names to apache_beam.egg-info/top_level.txt
writing manifest file &#x27;apache_beam.egg-info/SOURCES.txt&#x27;
reading manifest file &#x27;apache_beam.egg-info/SOURCES.txt&#x27;
reading manifest template &#x27;MANIFEST.in&#x27;
warning: no files found matching &#x27;NOTICE&#x27;
warning: no files found matching &#x27;LICENSE&#x27;
warning: no files found matching &#x27;LICENSE.python&#x27;
writing manifest file &#x27;apache_beam.egg-info/SOURCES.txt&#x27;

ERROR Unmet dependencies (checked against /nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/bin/python3.14):
	numpy&lt;2.5.0,&gt;=1.14.3
		wanted: &lt;2.5.0,&gt;=1.14.3
		found: 2.5.1</pre>

python314Packages.daft
<pre>   Compiling daft-shuffles v0.7.14 (/build/source/src/daft-shuffles)
warning: `daft-scan` (lib) generated 1 warning
   Compiling daft-local-execution v0.7.14 (/build/source/src/daft-local-execution)
warning: `daft-logical-plan` (lib) generated 1 warning
   Compiling daft v0.7.14 (/build/source)
    Finished `release` profile [optimized] target(s) in 4m 48s
🚉 Overriding platform tag from _PYTHON_HOST_PLATFORM environment variable as linux_x86_64.
📦 Built wheel for abi3 Python ≥ 3.10 to /build/source/dist/daft-0.7.14-cp310-abi3-linux_x86_64.whl
/build/source/dist /build/source
Unpacking to: unpacked/daft-0.7.14...OK
Repacking wheel as ./daft-0.7.14-cp310-abi3-linux_x86_64.whl...OK
/build/source
Finished maturinBuildHook
buildPhase completed in 5 minutes 2 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for daft-0.7.14-cp310-abi3-linux_x86_64.whl
  - pyarrow&lt;24.0.0,&gt;=8.0.0 not satisfied by version 24.0.0
  - tqdm&lt;4.68.0 not satisfied by version 4.68.4</pre>

python314Packages.trino-python-client
<pre>Traceback (most recent call last):
  File &quot;/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py&quot;, line 407, in from_name
    return next(iter(cls.discover(name=name)))
StopIteration

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    from importlib.metadata import version; import sys; print(version(sys.argv[1]))
                                                              ~~~~~~~^^^^^^^^^^^^^
  File &quot;/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py&quot;, line 987, in version
    return distribution(distribution_name).version
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py&quot;, line 960, in distribution
    return Distribution.from_name(distribution_name)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py&quot;, line 409, in from_name
    raise PackageNotFoundError(name)
importlib.metadata.PackageNotFoundError: No package metadata was found for trino-python-client</pre>

---
WARNING: Some logs were not included in this report: there were too many.
