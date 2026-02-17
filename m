From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.requests-hardened: init at 1.2.0
Date: Tue, 17 Feb 2026 03:14:16 +0000
Message-ID: <490605.c3911922889@nixpkgs.nixlore.dev>
In-Reply-To: <490605@nixpkgs.nixlore.dev>
References: <490605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490605#issuecomment-3911922889
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 490605`
Commit: `9b4b70a7954e132e64a755a9a08e6ebe29cd978d`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- netbox_4_2
- netbox_4_3
- picosnitch
- picosnitch.dist

  :x: 92 packages failed to build:

- mlflow-server
- mlflow-server.dist
- open-webui
- open-webui.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.executorch
- python313Packages.executorch.dist
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-anthropic.dist
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-azure-dynamic-sessions.dist
- python313Packages.langchain-classic
- python313Packages.langchain-classic.dist
- python313Packages.langchain-community
- python313Packages.langchain-community.dist
- python313Packages.langchain-deepseek
- python313Packages.langchain-deepseek.dist
- python313Packages.langchain-experimental
- python313Packages.langchain-experimental.dist
- python313Packages.langchain-mongodb
- python313Packages.langchain-mongodb.dist
- python313Packages.langchain-openai
- python313Packages.langchain-openai.dist
- python313Packages.langchain-xai
- python313Packages.langchain-xai.dist
- python313Packages.langchain.dist
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-mongodb.dist
- python313Packages.langgraph-store-mongodb
- python313Packages.langgraph-store-mongodb.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.odc-geo
- python313Packages.odc-geo.dist
- python313Packages.odc-loader
- python313Packages.odc-loader.dist
- python313Packages.odc-stac
- python313Packages.odc-stac.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python314Packages.databricks-sdk
- python314Packages.databricks-sdk.dist
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-anthropic.dist
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-azure-dynamic-sessions.dist
- python314Packages.langchain-classic
- python314Packages.langchain-classic.dist
- python314Packages.langchain-community
- python314Packages.langchain-community.dist
- python314Packages.langchain-deepseek
- python314Packages.langchain-deepseek.dist
- python314Packages.langchain-experimental
- python314Packages.langchain-experimental.dist
- python314Packages.langchain-mongodb
- python314Packages.langchain-mongodb.dist
- python314Packages.langchain-openai
- python314Packages.langchain-openai.dist
- python314Packages.langchain-xai
- python314Packages.langchain-xai.dist
- python314Packages.langchain.dist
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-mongodb.dist
- python314Packages.langgraph-store-mongodb
- python314Packages.langgraph-store-mongodb.dist
- python314Packages.mlflow
- python314Packages.mlflow.dist
- python314Packages.odc-geo
- python314Packages.odc-geo.dist
- python314Packages.odc-loader
- python314Packages.odc-loader.dist
- python314Packages.odc-stac
- python314Packages.odc-stac.dist
- python314Packages.reflex
- python314Packages.reflex-chakra
- python314Packages.reflex-chakra.dist
- python314Packages.reflex.dist
- python314Packages.sagemaker-mlflow
- python314Packages.sagemaker-mlflow.dist

  :white_check_mark: 726 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- alpaca
- apkleaks
- apkleaks.dist
- authentik
- azure-cli-extensions.rdbms-connect
- azure-cli-extensions.rdbms-connect.dist
- cgt-calc
- cgt-calc.dist
- checkov
- checkov.dist
- contact
- contact.dist
- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- cve-bin-tool
- cve-bin-tool.dist
- das
- das.dist
- deeptools
- deeptools.dist
- flattenReferencesGraph
- flattenReferencesGraph.dist
- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- glitchtip
- harlequin
- harlequin.dist
- hp2p
- jadx
- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- lutris
- lutris-free
- lutris-unwrapped
- marimo (python313Packages.marimo)
- marimo.dist (python313Packages.marimo.dist)
- meshtastic
- meshtastic.dist
- multiqc
- multiqc.dist
- netbox (netbox_4_4)
- newelle
- nominatim
- nominatim.dist
- oterm
- oterm.dist
- paperless-ngx
- paperless-ngx.dist
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- pgcli (python313Packages.pgcli)
- pgcli.dist (python313Packages.pgcli.dist)
- prowler
- prowler.dist
- py-wacz (python313Packages.wacz)
- py-wacz.dist (python313Packages.wacz.dist)
- python313Packages.aiosql
- python313Packages.aiosql.dist
- python313Packages.aiosql.doc
- python313Packages.altair
- python313Packages.altair.dist
- python313Packages.arviz
- python313Packages.arviz-plots
- python313Packages.arviz-plots.dist
- python313Packages.arviz.dist
- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python313Packages.backtesting
- python313Packages.backtesting.dist
- python313Packages.bambi
- python313Packages.bambi.dist
- python313Packages.bokeh
- python313Packages.bokeh.dist
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.bumps
- python313Packages.bumps.dist
- python313Packages.chart-studio
- python313Packages.chart-studio.dist
- python313Packages.cltk
- python313Packages.cltk.dist
- python313Packages.clu
- python313Packages.clu.dist
- python313Packages.coiled
- python313Packages.coiled.dist
- python313Packages.compressai
- python313Packages.compressai.dist
- python313Packages.corner
- python313Packages.corner.dist
- python313Packages.dalle-mini
- python313Packages.dalle-mini.dist
- python313Packages.dash
- python313Packages.dash-bootstrap-components
- python313Packages.dash-bootstrap-components.dist
- python313Packages.dash-bootstrap-templates
- python313Packages.dash-bootstrap-templates.dist
- python313Packages.dash.dist
- python313Packages.django-pgactivity
- python313Packages.django-pgactivity.dist
- python313Packages.django-pglock
- python313Packages.django-pglock.dist
- python313Packages.django-postgres-partition
- python313Packages.django-postgres-partition.dist
- python313Packages.django-tenants
- python313Packages.django-tenants.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.energyflow
- python313Packages.energyflow.dist
- python313Packages.experiment-utilities
- python313Packages.experiment-utilities.dist
- python313Packages.explorerscript
- python313Packages.explorerscript.dist
- python313Packages.extra-streamlit-components
- python313Packages.extra-streamlit-components.dist
- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.folium
- python313Packages.folium.dist
- python313Packages.formulaic
- python313Packages.formulaic.dist
- python313Packages.frictionless
- python313Packages.frictionless.dist
- python313Packages.geoarrow-pyarrow
- python313Packages.geoarrow-pyarrow.dist
- python313Packages.geodatasets
- python313Packages.geodatasets.dist
- python313Packages.geopandas
- python313Packages.geopandas.dist
- python313Packages.geoparquet
- python313Packages.geoparquet.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.harlequin-postgres
- python313Packages.harlequin-postgres.dist
- python313Packages.heudiconv
- python313Packages.heudiconv.dist
- python313Packages.holistic-trace-analysis
- python313Packages.holistic-trace-analysis.dist
- python313Packages.holoviews
- python313Packages.holoviews.dist
- python313Packages.hvplot
- python313Packages.hvplot.dist
- python313Packages.igraph
- python313Packages.igraph.dist
- python313Packages.inequality
- python313Packages.inequality.dist
- python313Packages.intake
- python313Packages.intake.dist
- python313Packages.iplotx
- python313Packages.iplotx.dist
- python313Packages.itables
- python313Packages.itables.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.kmapper
- python313Packages.kmapper.dist
- python313Packages.kokoro
- python313Packages.kokoro.dist
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-postgres.dist
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-prebuilt.dist
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-runtime-inmem.dist
- python313Packages.langgraph.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.leidenalg
- python313Packages.leidenalg.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.libpysal
- python313Packages.libpysal.dist
- python313Packages.lida
- python313Packages.lida.dist
- python313Packages.lifelines
- python313Packages.lifelines.dist
- python313Packages.linearmodels
- python313Packages.linearmodels.dist
- python313Packages.livelossplot
- python313Packages.livelossplot.dist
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
- python313Packages.mapclassify
- python313Packages.mapclassify.dist
- python313Packages.mayim
- python313Packages.mayim.dist
- python313Packages.meshtastic
- python313Packages.meshtastic.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.moddb
- python313Packages.moddb.dist
- python313Packages.momepy
- python313Packages.momepy.dist
- python313Packages.msticpy
- python313Packages.msticpy.dist
- python313Packages.narwhals
- python313Packages.narwhals.dist
- python313Packages.nbsmoke
- python313Packages.nbsmoke.dist
- python313Packages.netbox-attachments
- python313Packages.netbox-attachments.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-contract
- python313Packages.netbox-contract.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-floorplan-plugin
- python313Packages.netbox-floorplan-plugin.dist
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-interface-synchronization.dist
- python313Packages.netbox-napalm-plugin
- python313Packages.netbox-napalm-plugin.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-qrcode
- python313Packages.netbox-qrcode.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python313Packages.netbox-topology-views
- python313Packages.netbox-topology-views.dist
- python313Packages.neurokit2
- python313Packages.neurokit2.dist
- python313Packages.niaarm
- python313Packages.niaarm.dist
- python313Packages.nipype
- python313Packages.nipype.dist
- python313Packages.niworkflows
- python313Packages.niworkflows.dist
- python313Packages.nominatim-api
- python313Packages.nominatim-api.dist
- python313Packages.nutpie
- python313Packages.nutpie.dist
- python313Packages.optuna
- python313Packages.optuna-dashboard
- python313Packages.optuna-dashboard.dist
- python313Packages.optuna.dist
- python313Packages.osmnx
- python313Packages.osmnx.dist
- python313Packages.pandantic
- python313Packages.pandantic.dist
- python313Packages.pandas-stubs
- python313Packages.pandas-stubs.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.panel
- python313Packages.panel.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.pgspecial
- python313Packages.pgspecial.dist
- python313Packages.pgvector
- python313Packages.pgvector.dist
- python313Packages.plopp
- python313Packages.plopp.dist
- python313Packages.plotly
- python313Packages.plotly.dist
- python313Packages.plotnine
- python313Packages.plotnine.dist
- python313Packages.pproxy
- python313Packages.pproxy.dist
- python313Packages.psnawp
- python313Packages.psnawp.dist
- python313Packages.psycopg
- python313Packages.psycopg.dist
- python313Packages.psycopg.doc
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
- python313Packages.pybids
- python313Packages.pybids.dist
- python313Packages.pymc
- python313Packages.pymc.dist
- python313Packages.pymoo
- python313Packages.pymoo.dist
- python313Packages.pyrate-limiter
- python313Packages.pyrate-limiter.dist
- python313Packages.pyreadstat
- python313Packages.pyreadstat.dist
- python313Packages.pytest-postgresql
- python313Packages.pytest-postgresql.dist
- python313Packages.python-roborock
- python313Packages.python-roborock.dist
- python313Packages.requests-hardened
- python313Packages.requests-hardened.dist
- python313Packages.sasmodels
- python313Packages.sasmodels.dist
- python313Packages.scikit-tda
- python313Packages.scikit-tda.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- python313Packages.skops
- python313Packages.skops.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- python313Packages.skytemple-dtef
- python313Packages.skytemple-dtef.dist
- python313Packages.skytemple-files
- python313Packages.skytemple-files.dist
- python313Packages.skytemple-ssb-debugger
- python313Packages.skytemple-ssb-debugger.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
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
- python313Packages.sqlframe
- python313Packages.sqlframe.dist
- python313Packages.st-pages
- python313Packages.st-pages.dist
- streamlit (python313Packages.streamlit)
- python313Packages.streamlit-avatar
- python313Packages.streamlit-avatar.dist
- python313Packages.streamlit-card
- python313Packages.streamlit-card.dist
- python313Packages.streamlit-echarts
- python313Packages.streamlit-echarts.dist
- python313Packages.streamlit-folium
- python313Packages.streamlit-folium.dist
- python313Packages.streamlit-kpi-card
- python313Packages.streamlit-kpi-card.dist
- python313Packages.streamlit-notify
- python313Packages.streamlit-notify.dist
- streamlit.dist (python313Packages.streamlit.dist)
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist
- python313Packages.swh-auth
- python313Packages.swh-auth.dist
- python313Packages.swh-core
- python313Packages.swh-core.dist
- python313Packages.swh-export
- python313Packages.swh-export.dist
- python313Packages.swh-journal
- python313Packages.swh-journal.dist
- python313Packages.swh-objstorage
- python313Packages.swh-objstorage.dist
- python313Packages.swh-scanner
- python313Packages.swh-scanner.dist
- python313Packages.swh-scheduler
- python313Packages.swh-scheduler.dist
- python313Packages.swh-storage
- python313Packages.swh-storage.dist
- python313Packages.swh-web-client
- python313Packages.swh-web-client.dist
- python313Packages.synergy
- python313Packages.synergy.dist
- python313Packages.templateflow
- python313Packages.templateflow.dist
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist
- python313Packages.textacy
- python313Packages.textacy.dist
- python313Packages.textnets
- python313Packages.textnets.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python313Packages.vega
- python313Packages.vega.dist
- python313Packages.vmas
- python313Packages.vmas.dist
- python313Packages.wandb
- python313Packages.wandb.dist
- python313Packages.wktutils
- python313Packages.wktutils.dist
- python314Packages.aiosql
- python314Packages.aiosql.dist
- python314Packages.aiosql.doc
- python314Packages.altair
- python314Packages.altair.dist
- python314Packages.arviz-plots
- python314Packages.arviz-plots.dist
- python314Packages.backtesting
- python314Packages.backtesting.dist
- python314Packages.bokeh
- python314Packages.bokeh.dist
- python314Packages.bsuite
- python314Packages.bsuite.dist
- python314Packages.bumps
- python314Packages.bumps.dist
- python314Packages.chart-studio
- python314Packages.chart-studio.dist
- python314Packages.coiled
- python314Packages.coiled.dist
- python314Packages.compressai
- python314Packages.compressai.dist
- python314Packages.dash
- python314Packages.dash-bootstrap-components
- python314Packages.dash-bootstrap-components.dist
- python314Packages.dash-bootstrap-templates
- python314Packages.dash-bootstrap-templates.dist
- python314Packages.dash.dist
- python314Packages.django-pgactivity
- python314Packages.django-pgactivity.dist
- python314Packages.django-pglock
- python314Packages.django-pglock.dist
- python314Packages.django-postgres-partition
- python314Packages.django-postgres-partition.dist
- python314Packages.django-tenants
- python314Packages.django-tenants.dist
- python314Packages.experiment-utilities
- python314Packages.experiment-utilities.dist
- python314Packages.explorerscript
- python314Packages.explorerscript.dist
- python314Packages.extra-streamlit-components
- python314Packages.extra-streamlit-components.dist
- python314Packages.folium
- python314Packages.folium.dist
- python314Packages.formulaic
- python314Packages.formulaic.dist
- python314Packages.geoarrow-pyarrow
- python314Packages.geoarrow-pyarrow.dist
- python314Packages.geodatasets
- python314Packages.geodatasets.dist
- python314Packages.geopandas
- python314Packages.geopandas.dist
- python314Packages.geoparquet
- python314Packages.geoparquet.dist
- python314Packages.gradio
- python314Packages.gradio.dist
- python314Packages.great-tables
- python314Packages.great-tables.dist
- python314Packages.harlequin-postgres
- python314Packages.harlequin-postgres.dist
- python314Packages.heudiconv
- python314Packages.heudiconv.dist
- python314Packages.holistic-trace-analysis
- python314Packages.holistic-trace-analysis.dist
- python314Packages.holoviews
- python314Packages.holoviews.dist
- python314Packages.hvplot
- python314Packages.hvplot.dist
- python314Packages.igraph
- python314Packages.igraph.dist
- python314Packages.inequality
- python314Packages.inequality.dist
- python314Packages.intake
- python314Packages.intake.dist
- python314Packages.iplotx
- python314Packages.iplotx.dist
- python314Packages.itables
- python314Packages.itables.dist
- python314Packages.k-diffusion
- python314Packages.k-diffusion.dist
- python314Packages.kmapper
- python314Packages.kmapper.dist
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint-postgres
- python314Packages.langgraph-checkpoint-postgres.dist
- python314Packages.langgraph-cli
- python314Packages.langgraph-cli.dist
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-prebuilt.dist
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-runtime-inmem.dist
- python314Packages.langgraph.dist
- python314Packages.layoutparser
- python314Packages.layoutparser.dist
- python314Packages.leidenalg
- python314Packages.leidenalg.dist
- python314Packages.libpysal
- python314Packages.libpysal.dist
- python314Packages.lida
- python314Packages.lida.dist
- python314Packages.lifelines
- python314Packages.lifelines.dist
- python314Packages.linearmodels
- python314Packages.linearmodels.dist
- python314Packages.livelossplot
- python314Packages.livelossplot.dist
- python314Packages.mapclassify
- python314Packages.mapclassify.dist
- python314Packages.marimo
- python314Packages.marimo.dist
- python314Packages.mayim
- python314Packages.mayim.dist
- python314Packages.meshtastic
- python314Packages.meshtastic.dist
- python314Packages.mlcroissant
- python314Packages.mlcroissant.dist
- python314Packages.moddb
- python314Packages.moddb.dist
- python314Packages.momepy
- python314Packages.momepy.dist
- python314Packages.msticpy
- python314Packages.msticpy.dist
- python314Packages.narwhals
- python314Packages.narwhals.dist
- python314Packages.nbsmoke
- python314Packages.nbsmoke.dist
- python314Packages.netbox-bgp
- python314Packages.netbox-bgp.dist
- python314Packages.netbox-documents
- python314Packages.netbox-documents.dist
- python314Packages.netbox-interface-synchronization
- python314Packages.netbox-interface-synchronization.dist
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-plugin-prometheus-sd.dist
- python314Packages.netbox-qrcode
- python314Packages.netbox-qrcode.dist
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-reorder-rack.dist
- python314Packages.netbox-routing
- python314Packages.netbox-routing.dist
- python314Packages.neurokit2
- python314Packages.neurokit2.dist
- python314Packages.niaarm
- python314Packages.niaarm.dist
- python314Packages.nipype
- python314Packages.nipype.dist
- python314Packages.niworkflows
- python314Packages.niworkflows.dist
- python314Packages.nominatim-api
- python314Packages.nominatim-api.dist
- python314Packages.osmnx
- python314Packages.osmnx.dist
- python314Packages.pandantic
- python314Packages.pandantic.dist
- python314Packages.pandas-stubs
- python314Packages.pandas-stubs.dist
- python314Packages.pandera
- python314Packages.pandera.dist
- python314Packages.panel
- python314Packages.panel.dist
- python314Packages.pdfplumber
- python314Packages.pdfplumber.dist
- python314Packages.pgcli
- python314Packages.pgcli.dist
- python314Packages.pgspecial
- python314Packages.pgspecial.dist
- python314Packages.pgvector
- python314Packages.pgvector.dist
- python314Packages.plopp
- python314Packages.plopp.dist
- python314Packages.plotly
- python314Packages.plotly.dist
- python314Packages.plotnine
- python314Packages.plotnine.dist
- python314Packages.pproxy
- python314Packages.pproxy.dist
- python314Packages.psnawp
- python314Packages.psnawp.dist
- python314Packages.psycopg
- python314Packages.psycopg.dist
- python314Packages.psycopg.doc
- python314Packages.pybids
- python314Packages.pybids.dist
- python314Packages.pyrate-limiter
- python314Packages.pyrate-limiter.dist
- python314Packages.pyreadstat
- python314Packages.pyreadstat.dist
- python314Packages.pytest-postgresql
- python314Packages.pytest-postgresql.dist
- python314Packages.python-roborock
- python314Packages.python-roborock.dist
- python314Packages.requests-hardened
- python314Packages.requests-hardened.dist
- python314Packages.sasmodels
- python314Packages.sasmodels.dist
- python314Packages.scikit-tda
- python314Packages.scikit-tda.dist
- python314Packages.shiny
- python314Packages.shiny.dist
- python314Packages.skops
- python314Packages.skops.dist
- python314Packages.skytemple-dtef
- python314Packages.skytemple-dtef.dist
- python314Packages.skytemple-files
- python314Packages.skytemple-files.dist
- python314Packages.skytemple-ssb-debugger
- python314Packages.skytemple-ssb-debugger.dist
- python314Packages.smolagents
- python314Packages.smolagents.dist
- python314Packages.spacy-loggers
- python314Packages.spacy-loggers.dist
- python314Packages.sqlframe
- python314Packages.sqlframe.dist
- python314Packages.st-pages
- python314Packages.st-pages.dist
- python314Packages.streamlit
- python314Packages.streamlit-avatar
- python314Packages.streamlit-avatar.dist
- python314Packages.streamlit-card
- python314Packages.streamlit-card.dist
- python314Packages.streamlit-echarts
- python314Packages.streamlit-echarts.dist
- python314Packages.streamlit-folium
- python314Packages.streamlit-folium.dist
- python314Packages.streamlit-kpi-card
- python314Packages.streamlit-kpi-card.dist
- python314Packages.streamlit-notify
- python314Packages.streamlit-notify.dist
- python314Packages.streamlit.dist
- python314Packages.synergy
- python314Packages.synergy.dist
- python314Packages.templateflow
- python314Packages.templateflow.dist
- python314Packages.txtai
- python314Packages.txtai.dist
- python314Packages.unstructured-inference
- python314Packages.unstructured-inference.dist
- python314Packages.vega
- python314Packages.vega.dist
- python314Packages.wandb
- python314Packages.wandb.dist
- python314Packages.wktutils
- python314Packages.wktutils.dist
- quark-engine
- quark-engine.dist
- rembg
- rembg.dist
- sasview
- sasview.dist
- skytemple
- skytemple.dist
- sptk
- supercell-wx
- swh
- tests.home-assistant-component-tests.playstation_network
- tests.home-assistant-component-tests.roborock
- theharvester
- theharvester.dist
- tocpdf
- tocpdf.dist
- tts
- tts.dist
- umap
- umap.dist
- unstructured-api
- whisper-ctranslate2
- whisper-ctranslate2.dist

---

Error logs: `x86_64-linux`

python313Packages.langchain
<pre>tests/unit_tests/agents/test_return_direct_spec.py:35: 12 warnings
  /build/source/libs/langchain_v1/tests/unit_tests/agents/test_return_direct_spec.py:35: PytestCollectionWarning: cannot collect test class &#x27;TestCase&#x27; because it has a __init__ constructor (from: tests/unit_tests/agents/test_return_direct_spec.py)
    class TestCase(BaseSchema):

tests/unit_tests/agents/middleware/implementations/test_summarization.py::test_summarization_middleware_full_workflow
  /build/source/libs/langchain_v1/tests/unit_tests/agents/middleware/implementations/test_summarization.py:428: DeprecationWarning: max_tokens_before_summary is deprecated. Use trigger=(&#x27;tokens&#x27;, value) instead.
    middleware = SummarizationMiddleware(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================= slowest 5 durations ==============================
1.02s call     tests/unit_tests/agents/middleware/implementations/test_shell_tool.py::test_startup_command_failure
1.02s call     tests/unit_tests/agents/middleware/implementations/test_shell_tool.py::test_shutdown_command_failure_logged
0.78s call     tests/unit_tests/agents/middleware/implementations/test_tool_retry.py::test_tool_retry_backoff_timing
0.75s call     tests/unit_tests/agents/middleware/implementations/test_tool_retry.py::test_tool_retry_async_backoff_timing
0.75s call     tests/unit_tests/agents/middleware/implementations/test_model_retry.py::test_model_retry_backoff_timing
=========================== short test summary info ============================
FAILED tests/unit_tests/agents/middleware/implementations/test_shell_tool.py::test_truncation_by_bytes - AssertionError: assert &#x27;truncated at 50 bytes&#x27; in &#x27;[stderr] /nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/bash: line 1: python3: command not found\n\nexit code: 127&#x27;
 +  where &#x27;[stderr] /nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/bash: line 1: python3: command not found\n\nexit code: 127&#x27; = &lt;built-in method lower of str object at 0x7fffeebdbd60&gt;()
 +    where &lt;built-in method lower of str object at 0x7fffeebdbd60&gt; = &#x27;[stderr] /nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/bash: line 1: python3: command not found\n\nExit code: 127&#x27;.lower
=========== 1 failed, 696 passed, 16 skipped, 25 warnings in 21.85s ============</pre>

python313Packages.odc-geo
<pre>WARNING  rasterio._env:warp.py:387 CPLE_NotSupported in transformer options does not support option DTYPE
WARNING  rasterio._env:warp.py:387 CPLE_NotSupported in transformer options does not support option XSCALE
WARNING  rasterio._env:warp.py:387 CPLE_NotSupported in transformer options does not support option YSCALE
WARNING  rasterio._env:warp.py:387 CPLE_NotSupported in warp options does not support option DTYPE
WARNING  rasterio._env:warp.py:387 CPLE_NotSupported in transformer options does not support option DTYPE
WARNING  rasterio._env:warp.py:387 CPLE_NotSupported in transformer options does not support option XSCALE
WARNING  rasterio._env:warp.py:387 CPLE_NotSupported in transformer options does not support option YSCALE
WARNING  rasterio._env:warp.py:387 CPLE_NotSupported in warp options does not support option DTYPE
______________________ test_xr_reproject[xx_chunks1-None] ______________________

xx_epsg4326 = &lt;xarray.DataArray &#x27;zeros_like-e77fdc5e5040c3a4d88e3149f5e710b4&#x27; (latitude: 4,
                                        ... float64 64B -17.5 -12.5 -7.5 -2.5 2.5 7.5 12.5 17.5
    spatial_ref  int32 4B 4326
Attributes:
    crs:      epsg:4326

    @pytest.mark.parametrize(&quot;xx_time&quot;, [None, [&quot;2020-01-30&quot;]])
    @pytest.mark.parametrize(&quot;xx_chunks&quot;, [None, (-1, -1), (4, 4)])
    def test_xr_reproject(xx_epsg4326: xr.DataArray):
        assert isinstanc</pre>

python313Packages.reflex
<pre>  /build/source/reflex/utils/types.py:382: PydanticDeprecatedSince20:

  The `__fields__` attribute is deprecated, use the `model_fields` class property instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/

tests/units/test_attribute_access_type.py: 10 warnings
  /build/source/reflex/utils/types.py:384: PydanticDeprecatedSince20:

  The `__fields__` attribute is deprecated, use the `model_fields` class property instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/

tests/units/test_model.py::test_upcast_event_handler_arg[handler0-payload0]
  /build/source/reflex/state.py:1912: PydanticDeprecatedSince20:

  The `__fields__` attribute is deprecated, use the `model_fields` class property instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/units/test_state.py::test_state_manager_lock_expire - reflex.utils.exceptions.LockExpiredError: Lock expired for token 9dd07dd0-b...
FAILED tests/units/test_state.py::test_state_manager_lock_expire_contend - reflex.utils.exceptions.LockExpiredError: Lock expired for token 7c1c14db-5...
FAILED tests/units/test_state.py::test_state_manager_lock_warning_threshold_contend - reflex.utils.exceptions.LockExpiredError: Lock expired for token 787f921f-a...
= 3 failed, 3505 passed, 17 skipped, 31 deselected, 75 warnings in 112.56s (0:01:52) =</pre>

python314Packages.langchain
<pre>tests/unit_tests/agents/middleware/implementations/test_summarization.py::test_summarization_middleware_full_workflow
  /build/source/libs/langchain_v1/tests/unit_tests/agents/middleware/implementations/test_summarization.py:428: DeprecationWarning: max_tokens_before_summary is deprecated. Use trigger=(&#x27;tokens&#x27;, value) instead.
    middleware = SummarizationMiddleware(

tests/unit_tests/agents/test_agent_name.py: 18 warnings
  /nix/store/xw6g4q2nxl0chqd8v985rpf6xxaa9rgw-python3.14-langchain-core-1.2.7/lib/python3.14/site-packages/langchain_core/callbacks/manager.py:379: DeprecationWarning: &#x27;asyncio.iscoroutinefunction&#x27; is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
    if asyncio.iscoroutinefunction(event):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================= slowest 5 durations ==============================
1.02s call     tests/unit_tests/agents/middleware/implementations/test_shell_tool.py::test_shutdown_command_failure_logged
1.02s call     tests/unit_tests/agents/middleware/implementations/test_shell_tool.py::test_startup_command_failure
0.80s call     tests/unit_tests/agents/middleware/implementations/test_tool_retry.py::test_tool_retry_backoff_timing
0.79s call     tests/unit_tests/agents/middleware/implementations/test_tool_retry.py::test_tool_retry_async_backoff_timing
0.75s call     tests/unit_tests/agents/middleware/implementations/test_model_retry.py::test_model_retry_backoff_timing
=========================== short test summary info ============================
FAILED tests/unit_tests/agents/middleware/implementations/test_shell_tool.py::test_truncation_by_bytes - AssertionError: assert &#x27;truncated at 50 bytes&#x27; in &#x27;[stderr] /nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/bash: line 1: python3: command not found\n\nexit code: 127&#x27;
 +  where &#x27;[stderr] /nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/bash: line 1: python3: command not found\n\nexit code: 127&#x27; = &lt;built-in method lower of str object at 0x7fffee324ea0&gt;()
 +    where &lt;built-in method lower of str object at 0x7fffee324ea0&gt; = &#x27;[stderr] /nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/bash: line 1: python3: command not found\n\nExit code: 127&#x27;.lower
=========== 1 failed, 691 passed, 21 skipped, 56 warnings in 19.92s ============</pre>

python314Packages.odc-geo
<pre>
        assert xx_epsg4326.odc.reproject(3857, dtype=&quot;float32&quot;).dtype == &quot;float32&quot;

        yy = xr.Dataset({&quot;a&quot;: xx0, &quot;b&quot;: xx0 + 1, &quot;c&quot;: xr.DataArray([2, 3, 4])})
        assert isinstance(yy.odc, ODCExtensionDs)
        assert yy.odc.geobox == xx0.odc.geobox
        yy_ = yy.odc.reproject(dst_gbox)
        assert isinstance(yy_.odc, ODCExtensionDs)
        assert yy_.odc.geobox == dst_gbox
        assert yy_.a.odc.geobox == dst_gbox
        assert yy_.b.odc.geobox == dst_gbox
        assert (yy_.c == yy.c).all()

        yy_ = yy.odc.reproject(&quot;utm&quot;)
&gt;       assert yy_.odc.geobox.crs.proj.utm_zone is not None
E       assert None is not None
E        +  where None = &lt;Geographic 2D CRS: EPSG:4326&gt;\nName: WGS 84\nAxis Info [ellipsoidal]:\n- Lat[north]: Geodetic latitude (degree)\n- Lon[ea...-180.0, -90.0, 180.0, 90.0)\nDatum: World Geodetic System 1984 ensemble\n- Ellipsoid: WGS 84\n- Prime Meridian: Greenwich\n.utm_zone
E        +    where &lt;Geographic 2D CRS: EPSG:4326&gt;\nName: WGS 84\nAxis Info [ellipsoidal]:\n- Lat[north]: Geodetic latitude (degree)\n- Lon[ea...-180.0, -90.0, 180.0, 90.0)\nDatum: World Geodetic System 1984 ensemble\n- Ellipsoid: WGS 84\n- Prime Meridian: Greenwich\n = CRS(&#x27;GEOGCRS[&quot;WGS 84&quot;,ENSEMBLE[&quot;World Geodetic System 1984 ensemble&quot;,MEMBER[&quot;World Geodetic System 1984 (Transit)&quot;],ME...2925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;).proj
E        +      where CRS(&#x27;GEOGCRS[&quot;WGS 84&quot;,ENSEMBLE[&quot;World Geodetic System 1984 ensemble&quot;,MEMBER[&quot;World Geodetic System 1984 (Transit)&quot;],ME...2925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;) = GeoBox((8, 11), Affine(566047.0585719852, 0.0, -1698141.1757159554,\n       0.0, -566047.0585719852, 2264188.234287941)...925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;)).crs
E       </pre>

python314Packages.reflex
<pre>  /build/source/reflex/utils/types.py:382: PydanticDeprecatedSince20:

  The `__fields__` attribute is deprecated, use the `model_fields` class property instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/

tests/units/test_attribute_access_type.py: 10 warnings
  /build/source/reflex/utils/types.py:384: PydanticDeprecatedSince20:

  The `__fields__` attribute is deprecated, use the `model_fields` class property instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/

tests/units/test_model.py::test_upcast_event_handler_arg[handler0-payload0]
  /build/source/reflex/state.py:1912: PydanticDeprecatedSince20:

  The `__fields__` attribute is deprecated, use the `model_fields` class property instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/units/test_state.py::test_state_manager_lock_expire - reflex.utils.exceptions.LockExpiredError: Lock expired for token b3f1cfe7-c...
FAILED tests/units/test_state.py::test_state_manager_lock_expire_contend - reflex.utils.exceptions.LockExpiredError: Lock expired for token 7edc54be-c...
FAILED tests/units/test_state.py::test_state_manager_lock_warning_threshold_contend - reflex.utils.exceptions.LockExpiredError: Lock expired for token 81859583-9...
= 3 failed, 3505 passed, 17 skipped, 31 deselected, 76 warnings in 83.20s (0:01:23) =</pre>
