From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.openai: 2.33.0 -> 2.38.0, python3Packages.openai-agents: 0.6.9 -> 0.17.4
Date: Wed, 24 Jun 2026 09:23:58 +0000
Message-ID: <534727.c4787765619@nixpkgs.nixlore.dev>
In-Reply-To: <534727@nixpkgs.nixlore.dev>
References: <534727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534727#issuecomment-4787765619
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 534727`
Commit: `0ac017f93c595ba859bb8e8fca0b7a0d9a55984a`

---
### `x86_64-linux`

  :fast_forward: 7 packages marked as broken and skipped:

- checkov
- python313Packages.kserve
- python313Packages.llm-tools-quickjs
- python313Packages.torchrl
- python313Packages.vllm
- python314Packages.llm-tools-quickjs
- vllm

  :x: 448 packages failed to build:

- adscan
- aider-chat
- aider-chat-full
- aider-chat-with-browser
- aider-chat-with-help
- aider-chat-with-playwright
- alpaca
- apkleaks
- contact
- convertx
- crewai (python313Packages.crewai)
- cve-bin-tool
- das
- deeptools
- exo
- flatten-references-graph
- frigate
- ha-mcp
- heretic (python313Packages.heretic-llm)
- hp2p
- jadx
- libretranslate (python313Packages.libretranslate)
- litellm
- mapproxy
- markitdown-mcp
- mcp-nixos
- mealie
- meshtastic
- mlflow-server
- multiqc
- napari
- newelle
- ome_zarr (python313Packages.ome-zarr)
- open-webui
- oterm
- overturemaps
- prowler
- py3dtiles (python313Packages.py3dtiles)
- pyspread
- python313Packages.amd-quark
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.arviz
- python313Packages.arviz-base
- python313Packages.arviz-plots
- python313Packages.async-geotiff
- python313Packages.ax-platform
- python313Packages.bambi
- python313Packages.basemap
- python313Packages.bqplot
- python313Packages.bqscales
- python313Packages.bsuite
- python313Packages.bumps
- python313Packages.cartopy
- python313Packages.catboost
- python313Packages.cf-xarray
- python313Packages.chromadb
- python313Packages.cltk
- python313Packages.clu
- python313Packages.cmdstanpy
- python313Packages.codecarbon
- python313Packages.compressai
- python313Packages.corner
- python313Packages.daft
- python313Packages.dash
- python313Packages.dash-bootstrap-components
- python313Packages.dash-bootstrap-templates
- python313Packages.databricks-sdk
- python313Packages.datashader
- python313Packages.dm-sonnet
- python313Packages.energyflow
- python313Packages.executorch
- python313Packages.experiment-utilities
- python313Packages.explorerscript
- python313Packages.fastai
- python313Packages.fastmcp
- python313Packages.fireworks-ai
- python313Packages.folium
- python313Packages.geoarrow-pyarrow
- python313Packages.geoarrow-rust-core
- python313Packages.geoarrow-rust-io
- python313Packages.geodatasets
- python313Packages.geopandas
- python313Packages.geoparquet
- python313Packages.gradio
- python313Packages.holoviews
- python313Packages.hvplot
- python313Packages.igraph
- python313Packages.inequality
- python313Packages.intake
- python313Packages.iplotx
- python313Packages.ipydatagrid
- python313Packages.ipydatawidgets
- python313Packages.itables
- python313Packages.k-diffusion
- python313Packages.kmapper
- python313Packages.kokoro
- python313Packages.labelbox
- python313Packages.langchain-chroma
- python313Packages.langchain-community
- python313Packages.langchain-fireworks
- python313Packages.langchain-mongodb
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-store-mongodb
- python313Packages.layoutparser
- python313Packages.leidenalg
- python313Packages.lerobot
- python313Packages.libpysal
- python313Packages.lida
- python313Packages.linearmodels
- python313Packages.llama-cloud
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-core
- python313Packages.llama-index-embeddings-google-genai
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-legacy
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.mapclassify
- python313Packages.markitdown
- python313Packages.meshtastic
- python313Packages.mlcroissant
- python313Packages.mlflow
- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.momepy
- python313Packages.morecantile
- python313Packages.msticpy
- python313Packages.multiscale-spatial-image
- python313Packages.napari
- python313Packages.nbsmoke
- python313Packages.neurokit2
- python313Packages.niaarm
- python313Packages.niworkflows
- python313Packages.nutpie
- python313Packages.odc-geo
- python313Packages.odc-loader
- python313Packages.odc-stac
- python313Packages.ome-zarr-models
- python313Packages.openai-agents
- python313Packages.opensfm
- python313Packages.optuna
- python313Packages.optuna-dashboard
- python313Packages.osmnx
- python313Packages.osmpythontools
- python313Packages.pandantic
- python313Packages.pandas-flavor
- python313Packages.pandas-stubs
- python313Packages.pandera
- python313Packages.pdfplumber
- python313Packages.pingouin
- python313Packages.pint-xarray
- python313Packages.plopp
- python313Packages.plotly
- python313Packages.plotnine
- python313Packages.prophet
- python313Packages.pyannote-audio
- python313Packages.pyannote-pipeline
- python313Packages.pybids
- python313Packages.pydantic-zarr
- python313Packages.pygmt
- python313Packages.pyinterp
- python313Packages.pymc
- python313Packages.pymoo
- python313Packages.pyproj
- python313Packages.pythreejs
- python313Packages.pytorch-bench
- python313Packages.qcodes
- python313Packages.qcodes-contrib-drivers
- python313Packages.reflex
- python313Packages.rio-tiler
- python313Packages.rioxarray
- python313Packages.sagemaker-mlflow
- python313Packages.sasmodels
- python313Packages.scikit-tda
- python313Packages.scipp
- python313Packages.shimmy
- python313Packages.skops
- python313Packages.skrl
- python313Packages.skytemple-dtef
- python313Packages.skytemple-files
- python313Packages.skytemple-ssb-debugger
- python313Packages.smolagents
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-loggers
- python313Packages.spacy-lookups-data
- python313Packages.spacy-transformers
- python313Packages.spatial-image
- sphinx-gallery (python313Packages.sphinx-gallery)
- spyder (python313Packages.spyder)
- python313Packages.spyder-kernels
- python313Packages.streamlit-folium
- python313Packages.synergy
- python313Packages.tcia-utils
- python313Packages.templateflow
- python313Packages.tensorflow-datasets
- python313Packages.textacy
- python313Packages.textnets
- python313Packages.tinygrad
- python313Packages.torchtune
- python313Packages.traittypes
- python313Packages.translatehtml
- python313Packages.txtai
- python313Packages.unstructured-inference
- python313Packages.vegafusion
- python313Packages.viser
- python313Packages.vmas
- python313Packages.wandb
- whisperx (python313Packages.whisperx)
- python313Packages.wktutils
- python313Packages.xarray
- python313Packages.xarray-dataclass
- python313Packages.xarray-dataclasses
- python313Packages.xarray-einstats
- python313Packages.xclim
- python314Packages.altair
- python314Packages.amd-quark
- python314Packages.arviz
- python314Packages.arviz-base
- python314Packages.arviz-plots
- python314Packages.async-geotiff
- python314Packages.atopile
- python314Packages.ax-platform
- python314Packages.backtesting
- python314Packages.basemap
- python314Packages.bokeh
- python314Packages.bqplot
- python314Packages.bqscales
- python314Packages.bsuite
- python314Packages.bumps
- python314Packages.cartopy
- python314Packages.catboost
- python314Packages.cf-xarray
- python314Packages.chromadb
- python314Packages.cmdstanpy
- python314Packages.codecarbon
- python314Packages.coiled
- python314Packages.cometx
- python314Packages.compressai
- python314Packages.corner
- python314Packages.crewai
- python314Packages.dash
- python314Packages.dash-bootstrap-components
- python314Packages.dash-bootstrap-templates
- python314Packages.databricks-sdk
- python314Packages.datashader
- python314Packages.experiment-utilities
- python314Packages.explorerscript
- python314Packages.extra-streamlit-components
- python314Packages.fireworks-ai
- python314Packages.folium
- python314Packages.formulaic
- python314Packages.geoarrow-pyarrow
- python314Packages.geoarrow-rust-core
- python314Packages.geoarrow-rust-io
- python314Packages.geodatasets
- python314Packages.geopandas
- python314Packages.geoparquet
- python314Packages.gradio
- python314Packages.great-tables
- python314Packages.heretic-llm
- python314Packages.holoviews
- python314Packages.hvplot
- python314Packages.igraph
- python314Packages.inequality
- python314Packages.intake
- python314Packages.iplotx
- python314Packages.ipydatagrid
- python314Packages.ipydatawidgets
- python314Packages.itables
- python314Packages.jupysql
- python314Packages.jupysql-plugin
- python314Packages.k-diffusion
- python314Packages.kmapper
- python314Packages.labelbox
- python314Packages.lacuscore
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-aws
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-chroma
- python314Packages.langchain-classic
- python314Packages.langchain-community
- python314Packages.langchain-deepseek
- python314Packages.langchain-fireworks
- python314Packages.langchain-mongodb
- python314Packages.langchain-openai
- python314Packages.langchain-xai
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-cli
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-store-mongodb
- python314Packages.layoutparser
- python314Packages.leidenalg
- python314Packages.libpysal
- python314Packages.lida
- python314Packages.lifelines
- python314Packages.linearmodels
- python314Packages.livelossplot
- python314Packages.mapclassify
- python314Packages.marimo
- python314Packages.markitdown
- python314Packages.meshtastic
- python314Packages.mlcroissant
- python314Packages.mlflow
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.momepy
- python314Packages.morecantile
- python314Packages.msticpy
- python314Packages.multiscale-spatial-image
- python314Packages.napari
- python314Packages.narwhals
- python314Packages.nbsmoke
- python314Packages.neurokit2
- python314Packages.niaarm
- python314Packages.niworkflows
- python314Packages.odc-geo
- python314Packages.odc-loader
- python314Packages.odc-stac
- python314Packages.ome-zarr-models
- python314Packages.openai-agents
- python314Packages.opensfm
- python314Packages.optuna
- python314Packages.optuna-dashboard
- python314Packages.osmnx
- python314Packages.osmpythontools
- python314Packages.pandantic
- python314Packages.pandas-flavor
- python314Packages.pandas-stubs
- python314Packages.pandera
- python314Packages.panel
- python314Packages.pdfplumber
- python314Packages.pingouin
- python314Packages.pint-xarray
- python314Packages.ploomber-core
- python314Packages.plopp
- python314Packages.plotly
- python314Packages.plotnine
- python314Packages.prophet
- python314Packages.py3dtiles
- python314Packages.pyannote-audio
- python314Packages.pyannote-pipeline
- python314Packages.pybids
- python314Packages.pydantic-zarr
- python314Packages.pygmt
- python314Packages.pyinterp
- python314Packages.pymoo
- python314Packages.pypasser
- python314Packages.pyproj
- python314Packages.pyreadstat
- python314Packages.pythreejs
- python314Packages.pytorch-bench
- python314Packages.qcodes
- python314Packages.qcodes-contrib-drivers
- python314Packages.reflex
- python314Packages.rio-tiler
- python314Packages.rioxarray
- python314Packages.sagemaker-mlflow
- python314Packages.sasmodels
- python314Packages.scikit-tda
- python314Packages.scipp
- python314Packages.shiny
- python314Packages.skops
- python314Packages.skytemple-dtef
- python314Packages.skytemple-files
- python314Packages.skytemple-ssb-debugger
- python314Packages.smolagents
- python314Packages.spacy-loggers
- python314Packages.spatial-image
- python314Packages.sphinx-gallery
- python314Packages.spyder
- python314Packages.spyder-kernels
- python314Packages.st-pages
- python314Packages.streamlit
- python314Packages.streamlit-avatar
- python314Packages.streamlit-card
- python314Packages.streamlit-echarts
- python314Packages.streamlit-folium
- python314Packages.streamlit-kpi-card
- python314Packages.streamlit-notify
- python314Packages.synergy
- python314Packages.tami4edgeapi
- python314Packages.tcia-utils
- python314Packages.templateflow
- python314Packages.tinygrad
- python314Packages.traittypes
- python314Packages.txtai
- python314Packages.unstructured-inference
- python314Packages.vega
- python314Packages.vegafusion
- python314Packages.viser
- python314Packages.wandb
- python314Packages.whisperx
- python314Packages.wktutils
- python314Packages.xarray
- python314Packages.xarray-dataclass
- python314Packages.xarray-dataclasses
- python314Packages.xarray-einstats
- python314Packages.xclim
- quark-engine
- rembg
- sasview
- seagoat
- shell-gpt
- skytemple
- sptk
- strictdoc
- supercell-wx
- tandoor-recipes
- tests.home-assistant-components.august
- tests.home-assistant-components.tami4
- tests.home-assistant-components.yale
- tftui
- theharvester
- tocpdf
- tts
- unstructured-api
- vectorcode
- vimPlugins.vectorcode-nvim
- whisper-ctranslate2

  :white_check_mark: 190 packages built:

- aider-chat-with-bedrock
- apm-cli
- atopile (python313Packages.atopile)
- azure-cli-extensions.rdbms-connect
- babeldoc
- chatblade
- gnome-frog
- gpt-cli
- home-assistant-custom-components.local_openai
- lacus
- langgraph-cli (python313Packages.langgraph-cli)
- lasuite-docs
- lasuite-drive
- llm
- marimo (python313Packages.marimo)
- mycli
- openai (python313Packages.openai)
- openllm
- python313Packages.altair
- python313Packages.backtesting
- python313Packages.banks
- python313Packages.bokeh
- python313Packages.chatlas
- python313Packages.coiled
- python313Packages.cometx
- python313Packages.exa-py
- python313Packages.extra-streamlit-components
- python313Packages.fnllm
- python313Packages.formulaic
- python313Packages.great-tables
- python313Packages.home-assistant-datasets
- python313Packages.instructor
- python313Packages.jupysql
- python313Packages.jupysql-plugin
- python313Packages.lacuscore
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-aws
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-classic
- python313Packages.langchain-deepseek
- python313Packages.langchain-openai
- python313Packages.langchain-perplexity
- python313Packages.langchain-xai
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint-sqlite
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-runtime-inmem
- python313Packages.lifelines
- python313Packages.litellm
- python313Packages.livelossplot
- python313Packages.llama-stack-client
- python313Packages.llm
- python313Packages.llm-anthropic
- python313Packages.llm-cmd
- python313Packages.llm-command-r
- python313Packages.llm-deepseek
- python313Packages.llm-docs
- python313Packages.llm-echo
- python313Packages.llm-fragments-github
- python313Packages.llm-fragments-pypi
- python313Packages.llm-fragments-reader
- python313Packages.llm-fragments-symbex
- python313Packages.llm-gemini
- python313Packages.llm-gguf
- python313Packages.llm-git
- python313Packages.llm-github-copilot
- python313Packages.llm-grok
- python313Packages.llm-groq
- python313Packages.llm-hacker-news
- python313Packages.llm-jq
- python313Packages.llm-llama-server
- python313Packages.llm-lmstudio
- python313Packages.llm-mistral
- python313Packages.llm-ollama
- python313Packages.llm-openai-plugin
- python313Packages.llm-openrouter
- python313Packages.llm-pdf-to-images
- python313Packages.llm-perplexity
- python313Packages.llm-sentence-transformers
- python313Packages.llm-templates-fabric
- python313Packages.llm-templates-github
- python313Packages.llm-tools-datasette
- python313Packages.llm-tools-simpleeval
- python313Packages.llm-tools-sqlite
- python313Packages.llm-venice
- python313Packages.llm-video-frames
- python313Packages.llmx
- python313Packages.mistral-common
- python313Packages.narwhals
- python313Packages.outlines
- python313Packages.panel
- python313Packages.ploomber-core
- python313Packages.posthog
- python313Packages.pypasser
- python313Packages.pyreadstat
- python313Packages.shiny
- python313Packages.speechrecognition
- python313Packages.sqlframe
- python313Packages.sqlite-vec
- python313Packages.st-pages
- streamlit (python313Packages.streamlit)
- python313Packages.streamlit-avatar
- python313Packages.streamlit-card
- python313Packages.streamlit-echarts
- python313Packages.streamlit-kpi-card
- python313Packages.streamlit-notify
- python313Packages.tami4edgeapi
- python313Packages.vega
- python314Packages.banks
- python314Packages.chatlas
- python314Packages.exa-py
- python314Packages.fnllm
- python314Packages.home-assistant-datasets
- python314Packages.instructor
- python314Packages.langchain-perplexity
- python314Packages.langgraph-checkpoint-sqlite
- python314Packages.langgraph-prebuilt
- python314Packages.litellm
- python314Packages.llama-stack-client
- python314Packages.llm
- python314Packages.llm-anthropic
- python314Packages.llm-cmd
- python314Packages.llm-command-r
- python314Packages.llm-deepseek
- python314Packages.llm-docs
- python314Packages.llm-echo
- python314Packages.llm-fragments-github
- python314Packages.llm-fragments-pypi
- python314Packages.llm-fragments-reader
- python314Packages.llm-fragments-symbex
- python314Packages.llm-gemini
- python314Packages.llm-gguf
- python314Packages.llm-git
- python314Packages.llm-github-copilot
- python314Packages.llm-grok
- python314Packages.llm-groq
- python314Packages.llm-hacker-news
- python314Packages.llm-jq
- python314Packages.llm-llama-server
- python314Packages.llm-lmstudio
- python314Packages.llm-mistral
- python314Packages.llm-ollama
- python314Packages.llm-openai-plugin
- python314Packages.llm-openrouter
- python314Packages.llm-pdf-to-images
- python314Packages.llm-perplexity
- python314Packages.llm-sentence-transformers
- python314Packages.llm-templates-fabric
- python314Packages.llm-templates-github
- python314Packages.llm-tools-datasette
- python314Packages.llm-tools-simpleeval
- python314Packages.llm-tools-sqlite
- python314Packages.llm-venice
- python314Packages.llm-video-frames
- python314Packages.llmx
- python314Packages.mistral-common
- python314Packages.openai
- python314Packages.posthog
- python314Packages.speechrecognition
- python314Packages.sqlframe
- python314Packages.sqlite-vec
- shell-genie
- sploitscan
- tests.home-assistant-components.alexa
- tests.home-assistant-components.anthropic
- tests.home-assistant-components.automation
- tests.home-assistant-components.cast
- tests.home-assistant-components.cloud
- tests.home-assistant-components.default_config
- tests.home-assistant-components.http
- tests.home-assistant-components.loqed
- tests.home-assistant-components.miele
- tests.home-assistant-components.mobile_app
- tests.home-assistant-components.netatmo
- tests.home-assistant-components.onedrive
- tests.home-assistant-components.onedrive_for_business
- tests.home-assistant-components.open_router
- tests.home-assistant-components.openai_conversation
- tests.home-assistant-components.overseerr
- tests.home-assistant-components.ovhcloud_ai_endpoints
- tests.home-assistant-components.owntracks
- tests.home-assistant-components.plaato
- tests.home-assistant-components.rachio
- tests.home-assistant-components.script
- tests.home-assistant-components.toon
- tests.home-assistant-components.watts
- tests.home-assistant-components.withings
- tests.home-assistant-components.yolink
- textlsp

---

Error logs: `x86_64-linux`

aider-chat
<pre>rootdir: /build/source
configfile: pytest.ini
testpaths: tests/basic, tests/help, tests/browser, tests/scrape
plugins: anyio-4.13.0
collecting ...
collecting 7 items
collecting 54 items
collecting 124 items
collecting 202 items
collecting 336 items
collecting 427 items
collecting 455 items
collected 475 items / 14 deselected / 461 selected

tests/basic/test_analytics.py .......                                    [  1%]
tests/basic/test_aws_credentials.py .....                                [  2%]
tests/basic/test_coder.py ..........................................     [ 11%]
tests/basic/test_commands.py ........................................... [ 21%]
.........................                                                [ 26%]
tests/basic/test_deprecated.py </pre>

aider-chat-with-playwright
<pre>rootdir: /build/source
configfile: pytest.ini
testpaths: tests/basic, tests/help, tests/browser, tests/scrape
plugins: anyio-4.13.0
collecting ...
collecting 7 items
collecting 54 items
collecting 124 items
collecting 202 items
collecting 344 items
collecting 427 items
collecting 455 items
collected 475 items / 14 deselected / 461 selected

tests/basic/test_analytics.py .......                                    [  1%]
tests/basic/test_aws_credentials.py .....                                [  2%]
tests/basic/test_coder.py ..........................................     [ 11%]
tests/basic/test_commands.py ........................................... [ 21%]
.........................                                                [ 26%]
tests/basic/test_deprecated.py </pre>

mealie
<pre>shrinking RPATHs of ELF executables and libraries in /nix/store/9cb2sxmszvip1xm65ay6n5zgzg6vzvs4-mealie-3.19.2
checking for references to /build/ in /nix/store/9cb2sxmszvip1xm65ay6n5zgzg6vzvs4-mealie-3.19.2...
patching script interpreter paths in /nix/store/9cb2sxmszvip1xm65ay6n5zgzg6vzvs4-mealie-3.19.2
stripping (with command strip and flags -S -p) in  /nix/store/9cb2sxmszvip1xm65ay6n5zgzg6vzvs4-mealie-3.19.2/lib /nix/store/9cb2sxmszvip1xm65ay6n5zgzg6vzvs4-mealie-3.19.2/libexec /nix/store/9cb2sxmszvip1xm65ay6n5zgzg6vzvs4-mealie-3.19.2/bin
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_pg_connection_url_encode_password\)</pre>

python313Packages.chromadb
<pre>   Compiling rustls-webpki v0.103.9
   Compiling tokio-rustls v0.26.4
   Compiling rustls-platform-verifier v0.6.2
   Compiling hyper-rustls v0.27.7
   Compiling aws-smithy-http-client v1.1.12
   Compiling reqwest v0.12.28
   Compiling reqwest v0.13.2
   Compiling object_store v0.12.5
   Compiling aws-smithy-runtime v1.10.3
   Compiling aws-runtime v1.7.2
   Compiling sqlx v0.8.6
   Compiling sea-query-binder v0.7.0
   Compiling aws-sdk-sts v1.101.0
   Compiling aws-sdk-ssooidc v1.99.0
   Compiling aws-sdk-sso v1.97.0
   Compiling aws-sdk-s3 v1.119.0
   Compiling chroma-tracing v0.1.0 (/build/source/rust/tracing)
   Compiling chroma-metering v0.1.0 (/build/source/rust/metering)
   Compiling chroma-cache v0.1.0 (/build/source/rust/cache)
   Compiling aws-config v1.8.15</pre>

python313Packages.databricks-sdk
<pre>DEBUG    databricks.sdk:_base_client.py:306 POST /api/2.0/fs/create-download-url?path=/testfile/remote/path&amp;expire_time=2026-06-24T10:17:12Z
&lt; 500 None
INFO     databricks.sdk.mixins.files:files.py:2651 Falling back to download via Files API: Failed to create download URL: None
DEBUG    databricks.sdk.mixins.files:files.py:2652 Attempt via CSP APIs for /testfile/remote/path failed. Falling back to download via Files API
DEBUG    requests_mock.adapter:adapter.py:256 GET http://localhost/api/2.0/fs/files/testfile/remote/path 200
DEBUG    databricks.sdk:_base_client.py:306 GET /api/2.0/fs/files/testfile/remote/path
&lt; 200 None
&lt; [raw stream]
INFO     tests.test_files:test_files.py:1092 Downloading FILE with parallelism=False
DEBUG    databricks.sdk.mixins.files:files.py:2648 Attempting download of /testfile/remote/path via CSP APIs
DEBUG    requests_mock.adapter:adapter.py:256 POST http://localhost/api/2.0/fs/create-download-url?path=%2Ftestfile%2Fremote%2Fpath&amp;expire_time=2026-06-24T10%3A17%3A41Z 500
DEBUG    databricks.sdk:_base_client.py:306 POST /api/2.0/fs/create-download-url?path=/testfile/remote/path&amp;expire_time=2026-06-24T10:17:41Z
&lt; 500 None
INFO     databricks.sdk.mixins.files:files.py:2651 Falling back to download via Files API: Failed to create download URL: None
DEBUG    databricks.sdk.mixins.files:files.py:2652 Attempt via CSP APIs for /testfile/remote/path failed. Falling back to download via Files API
DEBUG    requests_mock.adapter:adapter.py:256 GET http://localhost/api/2.0/fs/files/testfile/remote/path 200
DEBUG    databricks.sdk:_base_client.py:306 GET /api/2.0/fs/files/testfile/remote/path
&lt; 200 None
&lt; [raw stream]
/nix/store/lhcgf2mgd9xpwbffvpvfcdmd7i8amjjp-pytest-check-hook/nix-support/setup-hook: line 23:   451 Killed                     /nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

python313Packages.fastmcp
<pre>    @pytest.mark.timeout(15)

tests/test_mcp_config.py:697
  /build/source/tests/test_mcp_config.py:697: PytestUnknownMarkWarning: Unknown pytest.mark.flaky - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.flaky(retries=3)

tests/test_mcp_config.py:759
  /build/source/tests/test_mcp_config.py:759: PytestUnknownMarkWarning: Unknown pytest.mark.flaky - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.flaky(retries=3)

tests/server/auth/providers/test_auth0.py: 2 warnings
tests/server/auth/providers/test_aws.py: 5 warnings
tests/server/auth/providers/test_azure_scopes.py: 7 warnings
tests/server/auth/providers/test_http_client.py: 5 warnings
tests/server/auth/test_oidc_proxy.py: 9 warnings
tests/server/auth/test_oidc_proxy_token.py: 12 warnings
  &lt;@beartype(key_value.aio.stores.base.BaseStore._warn_about_stability) at 0x7ffff2c27420&gt;:13: UserWarning: A configured store is unstable and may change in a backwards incompatible way. Use at your own risk.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
= 4862 passed, 8 skipped, 71 deselected, 14 xfailed, 56 warnings in 541.50s (0:09:01) =</pre>

python313Packages.gradio
<pre>133: let app = $state(data.app);
                          ^
134: let css_ready = false;
135: function handle_status(_status) {
9:17:13 AM [vite-plugin-svelte] src/routes/[...catchall]/+page.svelte:142:15 This reference only captures the initial value of `data`. Did you mean to reference it inside a closure instead?
https://svelte.dev/e/state_referenced_locally
140: let gradio_dev_mode = &quot;&quot;;
141: // Set window.gradio_config early so the load function can check it during hydration
142: if (browser &amp;&amp; data.config) {
                        ^
143:     window.gradio_config = data.config;
144: }
9:17:13 AM [vite-plugin-svelte] src/routes/[...catchall]/+page.svelte:143:27 This reference only captures the initial value of `data`. Did you mean to reference it inside a closure instead?
https://svelte.dev/e/state_referenced_locally
141: // Set window.gradio_config early so the load function can check it during hydration
142: if (browser &amp;&amp; data.config) {
143:     window.gradio_config = data.config;
                                    ^
144: }
145: onMount(async () =&gt; {</pre>

python313Packages.holoviews
<pre>collecting 4564 items / 10 skipped
collecting 4735 items / 10 skipped
collecting 5241 items / 70 skipped
collected 5313 items / 374 deselected / 70 skipped / 4939 selected

holoviews/tests/core/data/test_arrayinterface.py ...........ss........s. [  0%]
..................................ss                                     [  1%]
holoviews/tests/core/data/test_binneddatasets.py ....................... [  1%]
.....ss.sss..                                                            [  1%]
holoviews/tests/core/data/test_dictinterface.py ........................ [  2%]
...ssss..............s.......................................s.......... [  3%]
.....................................                                    [  4%]
holoviews/tests/core/data/test_gridinterface.py ........................ [  5%]
.........................s.............................................. [  6%]
........ss............................ssssssssssssssssssssssssssssssssss [  8%]
ssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss [  9%]
sssssssssssssssssssssssssssss........................................... [ 10%]
.......................................                                  [ 11%]
holoviews/tests/core/data/test_imageinterface.py ....................... [ 12%]
ss.........s...</pre>

python313Packages.langchain-community
<pre>shrinking RPATHs of ELF executables and libraries in /nix/store/8w7sf6pzhiwcz8rw5mracar28b412gqn-python3.13-langchain-community-0.4.1-dist
checking for references to /build/ in /nix/store/8w7sf6pzhiwcz8rw5mracar28b412gqn-python3.13-langchain-community-0.4.1-dist...
patching script interpreter paths in /nix/store/8w7sf6pzhiwcz8rw5mracar28b412gqn-python3.13-langchain-community-0.4.1-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: langchain_community
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest tests/unit_tests --ignore-glob=tests/unit_tests/document_loaders/test_gitbook.py --ignore-glob=tests/unit_tests/document_loaders/test_hugging_face.py --ignore-glob=tests/unit_tests/indexes/test_sql_record_manager.py -k not\ \(test_importable_all\)\ and\ not\ \(test_llm_caching\)\ and\ not\ \(test_llm_caching_async\)\ and\ not\ \(test_table_info\)\ and\ not\ \(test_sql_database_run\)</pre>

python313Packages.openai-agents
<pre>tests/test_output_tool.py .............                                  [ 78%]
tests/test_pretty_print.py ........                                      [ 78%]
tests/test_process_model_response.py ...........................         [ 79%]
tests/test_prompt_cache_key.py .............                             [ 79%]
tests/test_repl.py .                                                     [ 79%]
tests/test_responses_tracing.py ........                                 [ 80%]
tests/test_result_cast.py ..............                                 [ 80%]
tests/test_run.py ..                                                     [ 80%]
tests/test_run_config.py ......................                          [ 80%]
tests/test_run_context_approvals.py ..........                           [ 81%]
tests/test_run_context_wrapper.py ..........                             [ 81%]
tests/test_run_error_details.py ..                                       [ 81%]
tests/test_run_examples_script.py ............                           [ 81%]
tests/test_run_hooks.py .............                                    [ 81%]
tests/test_run_impl_resume_paths.py .........                            [ 82%]
tests/test_run_internal_approvals.py .......                             [ 82%]
tests/test_run_internal_error_handlers.py .....                          [ 82%]
tests/test_run_internal_items.py .....................                   [ 82%]
tests/test_run_state.py ................................................ [ 83%]
..........................................</pre>

python313Packages.pybids
<pre>
src/bids/layout/tests/test_db.py .                                       [  0%]
src/bids/layout/tests/test_layout.py ................................... [  8%]
....................................                                     [ 17%]
src/bids/layout/tests/test_models.py ......                              [ 18%]
src/bids/layout/tests/test_layout.py .                                   [ 19%]
src/bids/layout/tests/test_models.py ......                              [ 20%]
src/bids/layout/tests/test_layout.py .                                   [ 20%]
src/bids/layout/tests/test_models.py ......                              [ 22%]
src/bids/layout/tests/test_layout.py ...........................         [ 28%]
src/bids/layout/tests/test_layout_on_examples.py sssssssssssssssssssssss [ 34%]
ssssssssss                                                               [ 36%]
src/bids/layout/tests/test_models.py ..............                      [ 40%]
src/bids/layout/tests/test_path_building.py ........ssssssssssssssssssss [ 46%]
ssssssssssssssssss                                                       [ 51%]
src/bids/layout/tests/test_rootpath.py ....                              [ 52%]
src/bids/layout/tests/test_utils.py .........                            [ 54%]
src/bids/layout/tests/test_validation.py .                               [ 54%]
src/bids/layout/tests/test_writing.py ........                           [ 56%]
src/bids/modeling/tests/test_automodel.py </pre>

python313Packages.skops
<pre>collecting 278 items / 2 skipped
collected 1214 items / 3 deselected / 2 skipped / 1211 selected

skops/card/_model_card.py ..                                             [  0%]
skops/card/_parser.py .                                                  [  0%]
skops/card/tests/test_card.py .......................................... [  3%]
..........................................xx............................ [  9%]
..........................                                               [ 11%]
skops/cli/tests/test_cli_utils.py ......                                 [ 12%]
skops/cli/tests/test_convert.py ............                             [ 13%]
skops/cli/tests/test_entrypoint.py ..                                    [ 13%]
skops/cli/tests/test_update.py ................                          [ 14%]
skops/io/tests/test_audit.py ...........................                 [ 17%]
skops/io/tests/test_external.py ssssssssssssssssssssssssssssssssssssssss [ 20%]
sssssssssssssssssssssssss                                                [ 22%]
skops/io/tests/test_persist.py ......................................... [ 25%]
........................................................................ [ 31%]
........................................................................ [ 37%]
........................................................................ [ 43%]
................................................................</pre>

python313Packages.tinygrad
<pre>
  Traceback (most recent call last):
    File &quot;/build/source/tinygrad/runtime/support/compiler_cpu.py&quot;, line 72, in __del__
      llvm.LLVMDisposePassBuilderOptions(self.pbo)
                                         ^^^^^^^^
  AttributeError: &#x27;CPULLVMCompiler&#x27; object has no attribute &#x27;pbo&#x27;

  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))

test/backend/test_ops.py::TestOps::test_minimum
test/backend/test_ops.py::TestOps::test_minimum
  /build/source/tinygrad/uop/ops.py:941: DeprecationWarning: Bitwise inversion &#x27;~&#x27; on bool is deprecated and will be removed in Python 3.16. This returns the bitwise inversion of the underlying int object and is usually not what you expect from negating a bool. Use the &#x27;not&#x27; operator for boolean negation or ~int(x) if you really want the bitwise inversion of the underlying int.
    if self.op is Ops.XOR and s1_vmin == s1_vmax == -1 and isinstance(s0_vmin, int) and isinstance(s0_vmax, int): return ~s0_vmax, ~s0_vmin

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/amd/test_mockgpu_invalid.py::TestMockGPUInvalidInstruction::test_unsupported_instruction_raises - AssertionError: 9.663827256000332 not less than 9.0 : should exit immediately on emulator exception, took 9.7s
= 1 failed, 4318 passed, 755 skipped, 40 xfailed, 80 warnings in 349.71s (0:05:49) =</pre>

python313Packages.vegafusion
<pre>   Compiling syn v1.0.109
   Compiling ndarray v0.16.1
   Compiling rand_chacha v0.3.1
   Compiling thiserror-impl v1.0.69
   Compiling chrono-tz-build v0.3.0
   Compiling hashbrown v0.12.3
   Compiling rustc-hash v2.1.1
   Compiling tinystr v0.8.1
   Compiling potential_utf v0.1.2
   Compiling doc-comment v0.3.3
   Compiling icu_collections v2.0.0
   Compiling icu_locale_core v2.0.0
   Compiling futures-executor v0.3.31
   Compiling js-sys v0.3.77
   Compiling axum-core v0.4.5
   Compiling chrono-tz v0.9.0
   Compiling futures v0.3.31
   Compiling prost-build v0.13.5
   Compiling http-body v0.4.6
   Compiling async-stream-impl v0.3.6</pre>

python313Packages.xarray
<pre>collecting 0 items / 1 skipped
ready: 8/24 workers
ready: 9/24 workers
ready: 10/24 workers
ready: 11/24 workers
ready: 12/24 workers
ready: 13/24 workers
ready: 14/24 workers
ready: 15/24 workers
ready: 16/24 workers
ready: 17/24 workers
ready: 18/24 workers
ready: 19/24 workers
ready: 20/24 workers
ready: 21/24 workers
ready: 22/24 workers
ready: 23/24 workers
ready: 24/24 workers
collecting 0 items / 2 skipped
collecting 0 items / 3 skipped                                                 </pre>

python314Packages.atopile
<pre>Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/w62xcndvzw3qd46m3fcsb4iffykg060b-python3.14-atopile-0.12.5
shrinking /nix/store/w62xcndvzw3qd46m3fcsb4iffykg060b-python3.14-atopile-0.12.5/lib/python3.14/site-packages/faebryk_core_cpp.cpython-314-x86_64-linux-gnu.so
checking for references to /build/ in /nix/store/w62xcndvzw3qd46m3fcsb4iffykg060b-python3.14-atopile-0.12.5...
patching script interpreter paths in /nix/store/w62xcndvzw3qd46m3fcsb4iffykg060b-python3.14-atopile-0.12.5
stripping (with command strip and flags -S -p) in  /nix/store/w62xcndvzw3qd46m3fcsb4iffykg060b-python3.14-atopile-0.12.5/lib /nix/store/w62xcndvzw3qd46m3fcsb4iffykg060b-python3.14-atopile-0.12.5/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/7kmxvwd5d1pam567za2ydc72fjdrswbq-python3.14-atopile-0.12.5-dist
checking for references to /build/ in /nix/store/7kmxvwd5d1pam567za2ydc72fjdrswbq-python3.14-atopile-0.12.5-dist...
patching script interpreter paths in /nix/store/7kmxvwd5d1pam567za2ydc72fjdrswbq-python3.14-atopile-0.12.5-dist
Rewriting #!/nix/store/zrx2128nk8aadnvhjc3n8za9hw08hqx9-python3-3.14.4/bin/python3.14 to #!/nix/store/zrx2128nk8aadnvhjc3n8za9hw08hqx9-python3-3.14.4
wrapping `/nix/store/w62xcndvzw3qd46m3fcsb4iffykg060b-python3.14-atopile-0.12.5/bin/ato&#x27;...
Rewriting #!/nix/store/zrx2128nk8aadnvhjc3n8za9hw08hqx9-python3-3.14.4/bin/python3.14 to #!/nix/store/zrx2128nk8aadnvhjc3n8za9hw08hqx9-python3-3.14.4
wrapping `/nix/store/w62xcndvzw3qd46m3fcsb4iffykg060b-python3.14-atopile-0.12.5/bin/faebryk&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase</pre>

python314Packages.chromadb
<pre>   Compiling ipnet v2.12.0
   Compiling thiserror v2.0.18
   Compiling http v0.2.12
   Compiling rustversion v1.0.22
   Compiling syn v2.0.117
   Compiling hashbrown v0.15.5
   Compiling writeable v0.6.2
   Compiling crypto-common v0.1.7
   Compiling block-buffer v0.10.4
   Compiling powerfmt v0.2.0
   Compiling litemap v0.8.1
   Compiling heck v0.5.0
   Compiling digest v0.10.7
   Compiling untrusted v0.9.0
   Compiling time-core v0.1.8
   Compiling num-conv v0.2.0
   Compiling jobserver v0.1.34
   Compiling indexmap v2.13.0
   Compiling ident_case v1.0.1
   Compiling getrandom v0.2.17</pre>

python314Packages.langgraph
<pre>collecting: 3/24 workers
collecting: 4/24 workers
collecting: 5/24 workers
collecting: 6/24 workers
collecting: 7/24 workers
collecting: 8/24 workers
collecting: 9/24 workers
collecting: 10/24 workers
collecting: 10/24 workers
collecting: 11/24 workers
collecting: 11/24 workers
collecting: 11/24 workers
collecting: 11/24 workers
collecting: 12/24 workers
collecting: 13/24 workers
collecting: 14/24 workers
collecting: 14/24 workers
collecting: 14/24 workers
collecting: 14/24 workers
collecting: 15/24 workers</pre>

python314Packages.narwhals
<pre>initialized: 20/24 workers
initialized: 21/24 workers
initialized: 22/24 workers
initialized: 23/24 workers
initialized: 24/24 workers
ready: 1/24 workers
ready: 2/24 workers
ready: 3/24 workers
ready: 4/24 workers
ready: 5/24 workers
ready: 6/24 workers
ready: 7/24 workers
ready: 8/24 workers
ready: 9/24 workers
ready: 10/24 workers
ready: 11/24 workers
ready: 12/24 workers
ready: 13/24 workers
ready: 14/24 workers
ready: 15/24 workers</pre>

python314Packages.openai-agents
<pre>checking for references to /build/ in /nix/store/5rl2bml161jsa70ck642i5a9w8g21b85-python3.14-openai-agents-0.17.4...
patching script interpreter paths in /nix/store/5rl2bml161jsa70ck642i5a9w8g21b85-python3.14-openai-agents-0.17.4
stripping (with command strip and flags -S -p) in  /nix/store/5rl2bml161jsa70ck642i5a9w8g21b85-python3.14-openai-agents-0.17.4/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/m8lavhlq2f6nbcr48gbqr3wwyyhy76hi-python3.14-openai-agents-0.17.4-dist
checking for references to /build/ in /nix/store/m8lavhlq2f6nbcr48gbqr3wwyyhy76hi-python3.14-openai-agents-0.17.4-dist...
patching script interpreter paths in /nix/store/m8lavhlq2f6nbcr48gbqr3wwyyhy76hi-python3.14-openai-agents-0.17.4-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
pythonCatchConflictsPhase completed in 1 minutes 59 seconds
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: agents</pre>
