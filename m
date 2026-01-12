From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlTestHook: explicitly set encoding to UTF8
Date: Mon, 12 Jan 2026 08:12:11 +0000
Message-ID: <479043.c3737334695@nixpkgs.nixlore.dev>
In-Reply-To: <479043@nixpkgs.nixlore.dev>
References: <479043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479043#issuecomment-3737334695
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 479043`
Commit: `58e335f3dc9788f5e82d136526adf28b707f2724`

---
### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- netbox_4_2
- netbox_4_3
- picosnitch
- picosnitch.dist

  :x: 57 packages failed to build:

- oterm
- oterm.dist
- py-wacz (python313Packages.wacz)
- py-wacz.dist (python313Packages.wacz.dist)
- python313Packages.frictionless
- python313Packages.frictionless.dist
- python313Packages.odc-geo
- python313Packages.odc-geo.dist
- python313Packages.odc-loader
- python313Packages.odc-loader.dist
- python313Packages.odc-stac
- python313Packages.odc-stac.dist
- python313Packages.psycopg2cffi
- python313Packages.psycopg2cffi.dist
- python313Packages.skytemple-dtef
- python313Packages.skytemple-dtef.dist
- python313Packages.skytemple-files
- python313Packages.skytemple-files.dist
- python313Packages.skytemple-ssb-debugger
- python313Packages.skytemple-ssb-debugger.dist
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist
- python314Packages.coiled
- python314Packages.coiled.dist
- python314Packages.compressai
- python314Packages.compressai.dist
- python314Packages.heudiconv
- python314Packages.heudiconv.dist
- python314Packages.nipype
- python314Packages.nipype.dist
- python314Packages.niworkflows
- python314Packages.niworkflows.dist
- python314Packages.odc-geo
- python314Packages.odc-geo.dist
- python314Packages.odc-loader
- python314Packages.odc-loader.dist
- python314Packages.odc-stac
- python314Packages.odc-stac.dist
- python314Packages.psycopg2cffi
- python314Packages.psycopg2cffi.dist
- python314Packages.pybids
- python314Packages.pybids.dist
- python314Packages.skytemple-dtef
- python314Packages.skytemple-dtef.dist
- python314Packages.skytemple-files
- python314Packages.skytemple-files.dist
- python314Packages.skytemple-ssb-debugger
- python314Packages.skytemple-ssb-debugger.dist
- python314Packages.spacy-loggers
- python314Packages.spacy-loggers.dist
- python314Packages.templateflow
- python314Packages.templateflow.dist
- python314Packages.wandb
- python314Packages.wandb.dist
- skytemple
- skytemple.dist
- supercell-wx

  :white_check_mark: 869 packages built:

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
- checkov
- checkov.dist
- codd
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
- dendrite
- dnote
- fittrackee
- fittrackee.dist
- flattenReferencesGraph
- flattenReferencesGraph.dist
- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- glitchtip
- harlequin
- harlequin.dist
- haskellPackages.bcp47-orphans
- haskellPackages.bcp47-orphans.doc
- haskellPackages.beam-postgres
- haskellPackages.beam-postgres.doc
- haskellPackages.consumers
- haskellPackages.consumers-metrics-prometheus
- haskellPackages.consumers-metrics-prometheus.doc
- haskellPackages.consumers.doc
- haskellPackages.effectful-opaleye
- haskellPackages.effectful-opaleye.doc
- haskellPackages.effectful-postgresql
- haskellPackages.effectful-postgresql.doc
- haskellPackages.esqueleto
- haskellPackages.esqueleto-compat
- haskellPackages.esqueleto-compat.doc
- haskellPackages.esqueleto.doc
- haskellPackages.eventsourcing-postgresql
- haskellPackages.eventsourcing-postgresql.doc
- haskellPackages.fluffy
- haskellPackages.fluffy.data
- haskellPackages.fluffy.doc
- haskellPackages.gargoyle-postgresql-connect
- haskellPackages.gargoyle-postgresql-connect.doc
- haskellPackages.haskell-bee-redis
- haskellPackages.haskell-bee-redis.doc
- haskellPackages.haskell-bee-stm
- haskellPackages.haskell-bee-stm.doc
- haskellPackages.haskell-bee-tests
- haskellPackages.haskell-bee-tests.doc
- haskellPackages.haskell-pgmq
- haskellPackages.haskell-pgmq.data
- haskellPackages.haskell-pgmq.doc
- haskellPackages.haskoin-wallet
- haskellPackages.haskoin-wallet.doc
- haskellPackages.hnix-store-db
- haskellPackages.hnix-store-db.doc
- haskellPackages.hpqtypes
- haskellPackages.hpqtypes-effectful
- haskellPackages.hpqtypes-effectful.doc
- haskellPackages.hpqtypes-extras
- haskellPackages.hpqtypes-extras.doc
- haskellPackages.hpqtypes.doc
- haskellPackages.ihp
- haskellPackages.ihp-ide
- haskellPackages.ihp-ide.data
- haskellPackages.ihp-ide.doc
- haskellPackages.ihp-migrate
- haskellPackages.ihp-migrate.doc
- haskellPackages.ihp-postgresql-simple-extra
- haskellPackages.ihp-postgresql-simple-extra.doc
- haskellPackages.ihp.data
- haskellPackages.ihp.doc
- haskellPackages.log-postgres
- haskellPackages.log-postgres.doc
- haskellPackages.migrant-postgresql-simple
- haskellPackages.migrant-postgresql-simple.doc
- haskellPackages.morph
- haskellPackages.morph.doc
- haskellPackages.moto-postgresql
- haskellPackages.moto-postgresql.doc
- haskellPackages.opaleye
- haskellPackages.opaleye.doc
- haskellPackages.persistent-pagination
- haskellPackages.persistent-pagination.doc
- haskellPackages.persistent-postgresql
- haskellPackages.persistent-postgresql.doc
- haskellPackages.persistent-sql-lifted
- haskellPackages.persistent-sql-lifted.doc
- haskellPackages.persistent-typed-db
- haskellPackages.persistent-typed-db.doc
- haskellPackages.pipes-postgresql-simple
- haskellPackages.pipes-postgresql-simple.doc
- haskellPackages.postgres-websockets
- postgres-websockets (haskellPackages.postgres-websockets.bin, postgres-websockets.bin, postgres-websockets.doc)
- haskellPackages.postgres-websockets.doc
- haskellPackages.postgresql-connector
- haskellPackages.postgresql-connector.doc
- haskellPackages.postgresql-migration
- haskellPackages.postgresql-migration-persistent
- haskellPackages.postgresql-migration-persistent.doc
- haskellPackages.postgresql-migration.doc
- haskellPackages.postgresql-schema
- haskellPackages.postgresql-schema.data
- haskellPackages.postgresql-schema.doc
- haskellPackages.postgresql-simple
- haskellPackages.postgresql-simple-interpolate
- haskellPackages.postgresql-simple-interpolate.doc
- haskellPackages.postgresql-simple-migration
- haskellPackages.postgresql-simple-migration.doc
- haskellPackages.postgresql-simple.doc
- haskellPackages.postgresql-transactional
- haskellPackages.postgresql-transactional.doc
- haskellPackages.psql-helpers
- haskellPackages.psql-helpers.doc
- haskellPackages.psql-utils
- haskellPackages.psql-utils.doc
- haskellPackages.relocant
- haskellPackages.relocant.doc
- haskellPackages.rivet-adaptor-postgresql
- haskellPackages.rivet-adaptor-postgresql.doc
- haskellPackages.text-encode
- haskellPackages.tmp-proc-postgres
- haskellPackages.tmp-proc-postgres.doc
- home-assistant-component-tests.playstation_network
- home-assistant-component-tests.roborock
- hp2p
- irrd
- irrd.dist
- jadx
- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- marimo (python313Packages.marimo)
- marimo.dist (python313Packages.marimo.dist)
- meshtastic
- meshtastic.dist
- mlflow-server
- mlflow-server.dist
- multiqc
- multiqc.dist
- netbox (netbox_4_4)
- newelle
- nominatim
- nominatim.dist
- open-webui
- open-webui.dist
- paperless-ngx
- paperless-ngx.dist
- peering-manager
- pentestgpt
- pentestgpt.dist
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- pgcli (python313Packages.pgcli)
- pgcli.dist (python313Packages.pgcli.dist)
- postgresql14Packages.pointcloud
- postgresql14Packages.pointcloud.man
- postgresql14Packages.postgis
- postgresql14Packages.postgis.doc
- postgresql15Packages.pointcloud
- postgresql15Packages.pointcloud.man
- postgresql15Packages.postgis
- postgresql15Packages.postgis.doc
- postgresql16Packages.pointcloud
- postgresql16Packages.pointcloud.man
- postgresql16Packages.postgis
- postgresql16Packages.postgis.doc
- postgresqlPackages.pointcloud (postgresql17Packages.pointcloud)
- postgresqlPackages.pointcloud.man (postgresql17Packages.pointcloud.man)
- postgresqlPackages.postgis (postgresql17Packages.postgis)
- postgresqlPackages.postgis.doc (postgresql17Packages.postgis.doc)
- postgresql18Packages.pointcloud
- postgresql18Packages.pointcloud.man
- postgresql18Packages.postgis
- postgresql18Packages.postgis.doc
- postgresqlTestHook
- prowler
- prowler.dist
- python313Packages.aiosql
- python313Packages.aiosql.dist
- python313Packages.aiosql.doc
- python313Packages.altair
- python313Packages.altair.dist
- python313Packages.arviz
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
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.django-auditlog
- python313Packages.django-auditlog.dist
- python313Packages.django-pgactivity
- python313Packages.django-pgactivity.dist
- python313Packages.django-pglock
- python313Packages.django-pglock.dist
- python313Packages.django-postgres-partition
- python313Packages.django-postgres-partition.dist
- python313Packages.django-postgresql-netfields
- python313Packages.django-postgresql-netfields.dist
- python313Packages.django-tenants
- python313Packages.django-tenants.dist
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
- python313Packages.flask-dramatiq
- python313Packages.flask-dramatiq.dist
- python313Packages.folium
- python313Packages.folium.dist
- python313Packages.formulaic
- python313Packages.formulaic.dist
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
- python313Packages.kmapper
- python313Packages.kmapper.dist
- python313Packages.kokoro
- python313Packages.kokoro.dist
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
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-mongodb.dist
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-postgres.dist
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-prebuilt.dist
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-runtime-inmem.dist
- python313Packages.langgraph-store-mongodb
- python313Packages.langgraph-store-mongodb.dist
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
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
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
- python313Packages.piccolo
- python313Packages.piccolo.dist
- python313Packages.plopp
- python313Packages.plopp.dist
- python313Packages.plotly
- python313Packages.plotly.dist
- python313Packages.plotnine
- python313Packages.plotnine.dist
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
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.sasmodels
- python313Packages.sasmodels.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- python313Packages.skops
- python313Packages.skops.dist
- python313Packages.skrl
- python313Packages.skrl.dist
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
- python313Packages.textacy
- python313Packages.textacy.dist
- python313Packages.textnets
- python313Packages.textnets.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.vega
- python313Packages.vega.dist
- python313Packages.vmas
- python313Packages.vmas.dist
- python313Packages.wandb
- python313Packages.wandb.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python313Packages.wktutils
- python313Packages.wktutils.dist
- python314Packages.aiosql
- python314Packages.aiosql.dist
- python314Packages.aiosql.doc
- python314Packages.altair
- python314Packages.altair.dist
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
- python314Packages.dash
- python314Packages.dash-bootstrap-components
- python314Packages.dash-bootstrap-components.dist
- python314Packages.dash-bootstrap-templates
- python314Packages.dash-bootstrap-templates.dist
- python314Packages.dash.dist
- python314Packages.databricks-sdk
- python314Packages.databricks-sdk.dist
- python314Packages.django-auditlog
- python314Packages.django-auditlog.dist
- python314Packages.django-pgactivity
- python314Packages.django-pgactivity.dist
- python314Packages.django-pglock
- python314Packages.django-pglock.dist
- python314Packages.django-postgres-partition
- python314Packages.django-postgres-partition.dist
- python314Packages.django-postgresql-netfields
- python314Packages.django-postgresql-netfields.dist
- python314Packages.django-tenants
- python314Packages.django-tenants.dist
- python314Packages.experiment-utilities
- python314Packages.experiment-utilities.dist
- python314Packages.explorerscript
- python314Packages.explorerscript.dist
- python314Packages.extra-streamlit-components
- python314Packages.extra-streamlit-components.dist
- python314Packages.flask-dramatiq
- python314Packages.flask-dramatiq.dist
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
- python314Packages.kmapper
- python314Packages.kmapper.dist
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
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-mongodb.dist
- python314Packages.langgraph-checkpoint-postgres
- python314Packages.langgraph-checkpoint-postgres.dist
- python314Packages.langgraph-cli
- python314Packages.langgraph-cli.dist
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-prebuilt.dist
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-runtime-inmem.dist
- python314Packages.langgraph-store-mongodb
- python314Packages.langgraph-store-mongodb.dist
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
- python314Packages.piccolo
- python314Packages.piccolo.dist
- python314Packages.plotly
- python314Packages.plotly.dist
- python314Packages.plotnine
- python314Packages.plotnine.dist
- python314Packages.psnawp
- python314Packages.psnawp.dist
- python314Packages.psycopg
- python314Packages.psycopg.dist
- python314Packages.psycopg.doc
- python314Packages.pyrate-limiter
- python314Packages.pyrate-limiter.dist
- python314Packages.pyreadstat
- python314Packages.pyreadstat.dist
- python314Packages.pytest-postgresql
- python314Packages.pytest-postgresql.dist
- python314Packages.python-roborock
- python314Packages.python-roborock.dist
- python314Packages.reflex
- python314Packages.reflex-chakra
- python314Packages.reflex-chakra.dist
- python314Packages.reflex.dist
- python314Packages.sasmodels
- python314Packages.sasmodels.dist
- python314Packages.shiny
- python314Packages.shiny.dist
- python314Packages.skops
- python314Packages.skops.dist
- python314Packages.smolagents
- python314Packages.smolagents.dist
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
- python314Packages.txtai
- python314Packages.txtai.dist
- python314Packages.vega
- python314Packages.vega.dist
- python314Packages.wktutils
- python314Packages.wktutils.dist
- quark-engine
- quark-engine.dist
- rembg
- rembg.dist
- reshape
- sasview
- sasview.dist
- swh
- theharvester
- theharvester.dist
- tocpdf
- tocpdf.dist
- umap
- umap.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

---

Error logs: `aarch64-linux`

python313Packages.frictionless
<pre>
-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED frictionless/formats/sql/__spec__/duckdb/test_adapter.py::test_sql_adapter_types - sqlalchemy.exc.ProgrammingError: (_duckdb.CatalogException) Catalog Error: ...
FAILED frictionless/formats/sql/__spec__/duckdb/test_adapter.py::test_sql_adapter_views_support - sqlalchemy.exc.ProgrammingError: (_duckdb.CatalogException) Catalog Error: ...
FAILED frictionless/formats/sql/__spec__/duckdb/test_adapter.py::test_sql_adapter_resource_url_argument - sqlalchemy.exc.ProgrammingError: (_duckdb.CatalogException) Catalog Error: ...
FAILED frictionless/formats/sql/__spec__/duckdb/test_adapter.py::test_sql_adapter_package_url_argument - sqlalchemy.exc.ProgrammingError: (_duckdb.CatalogException) Catalog Error: ...
FAILED frictionless/formats/sql/__spec__/duckdb/test_adapter.py::test_sql_adapter_integer_enum_issue_776 - sqlalchemy.exc.ProgrammingError: (_duckdb.CatalogException) Catalog Error: ...
FAILED frictionless/formats/sql/__spec__/duckdb/test_parser.py::test_sql_parser - sqlalchemy.exc.ProgrammingError: (_duckdb.CatalogException) Catalog Error: ...
FAILED frictionless/formats/sql/__spec__/duckdb/test_parser.py::test_sql_parser_order_by - sqlalchemy.exc.ProgrammingError: (_duckdb.CatalogException) Catalog Error: ...
FAILED frictionless/formats/sql/__spec__/duckdb/test_parser.py::test_sql_parser_order_by_desc - sqlalchemy.exc.ProgrammingError: (_duckdb.CatalogException) Catalog Error: ...
FAILED frictionless/formats/sql/__spec__/duckdb/test_parser.py::test_sql_parser_where - sqlalchemy.exc.ProgrammingError: (_duckdb.CatalogException) Catalog Error: ...
FAILED frictionless/formats/sql/__spec__/duckdb/test_parser.py::test_sql_parser_header_false - sqlalchemy.exc.ProgrammingError: (_duckdb.CatalogException) Catalog Error: ...
FAILED frictionless/formats/sql/__spec__/duckdb/test_parser.py::test_sql_parser_write - sqlalchemy.exc.ProgrammingError: (_duckdb.CatalogException) Catalog Error: ...
FAILED frictionless/formats/sql/__spec__/duckdb/test_parser.py::test_sql_parser_write_where - sqlalchemy.exc.ProgrammingError: (_duckdb.CatalogException) Catalog Error: ...
FAILED frictionless/formats/sql/__spec__/duckdb/test_parser.py::test_sql_parser_describe_to_yaml_failing_issue_821 - sqlalchemy.exc.ProgrammingError: (_duckdb.CatalogException) Catalog Error: ...
FAILED frictionless/indexer/__spec__/test_resource.py::test_resource_index_sqlite[duckdb_url] - sqlalchemy.exc.ProgrammingError: (_duckdb.CatalogException) Catalog Error: ...
FAILED frictionless/indexer/__spec__/test_resource.py::test_resource_index_sqlite_with_metadata[duckdb_url] - sqlalchemy.exc.ProgrammingError: (_duckdb.CatalogException) Catalog Error: ...
FAILED frictionless/indexer/__spec__/test_resource.py::test_resource_index_sqlite_on_progress[duckdb_url] - sqlalchemy.exc.ProgrammingError: (_duckdb.CatalogException) Catalog Error: ...
=== 16 failed, 1660 passed, 280 skipped, 28 deselected, 5 warnings in 27.03s ===</pre>

python313Packages.odc-geo
<pre>E        +    where &lt;Geographic 2D CRS: EPSG:4326&gt;\nName: WGS 84\nAxis Info [ellipsoidal]:\n- Lat[north]: Geodetic latitude (degree)\n- Lon[ea...-180.0, -90.0, 180.0, 90.0)\nDatum: World Geodetic System 1984 ensemble\n- Ellipsoid: WGS 84\n- Prime Meridian: Greenwich\n = CRS(&#x27;GEOGCRS[&quot;WGS 84&quot;,ENSEMBLE[&quot;World Geodetic System 1984 ensemble&quot;,MEMBER[&quot;World Geodetic System 1984 (Transit)&quot;],ME...2925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;).proj
E        +      where CRS(&#x27;GEOGCRS[&quot;WGS 84&quot;,ENSEMBLE[&quot;World Geodetic System 1984 ensemble&quot;,MEMBER[&quot;World Geodetic System 1984 (Transit)&quot;],ME...2925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;) = GeoBox((8, 11), Affine(566047.0585719853, 0.0, -1698141.1757159557,\n       0.0, -566047.0585719852, 2264188.2342879414...925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;)).crs
E        +        where GeoBox((8, 11), Affine(566047.0585719853, 0.0, -1698141.1757159557,\n       0.0, -566047.0585719852, 2264188.2342879414...925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;)) = &lt;odc.geo._xr_interop.ODCExtensionDs object at 0xffff4dee2810&gt;.geobox
E        +          where &lt;odc.geo._xr_interop.ODCExtensionDs object at 0xffff4dee2810&gt; = &lt;xarray.Dataset&gt; Size: 540B\nDimensions:      (time: 1, y: 8, x: 11, dim_0: 3)\nCoordinates:\n  * time         (time) dat...     (time, y, x) uint16 176B dask.array&lt;chunksize=(1, 4, 4), meta=np.ndarray&gt;\n    c            (dim_0) int64 24B 2 3 4.odc

tests/test_xr_interop.py:499: AssertionError
=============================== warnings summary ===============================
tests/test_geom.py::test_gen_test_image_xy
  /build/source/odc/geo/testutils.py:122: RuntimeWarning: invalid value encountered in cast
    return a.astype(ii.dtype)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_xr_interop.py::test_xr_reproject[None-None] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[None-xx_time1] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[xx_chunks1-None] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[xx_chunks1-xx_time1] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[xx_chunks2-None] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[xx_chunks2-xx_time1] - assert None is not None
= 6 failed, 667 passed, 11 skipped, 79 deselected, 1 xfailed, 1 warning in 18.77s =</pre>

python313Packages.psycopg2cffi
<pre>
-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED psycopg2cffi/tests/psycopg2_tests/test_notify.py::NotifiesTests::test_many_notifies - ModuleNotFoundError: No module named &#x27;lib2to3&#x27;
FAILED psycopg2cffi/tests/psycopg2_tests/test_notify.py::NotifiesTests::test_notifies_received_on_execute - ModuleNotFoundError: No module named &#x27;lib2to3&#x27;
FAILED psycopg2cffi/tests/psycopg2_tests/test_notify.py::NotifiesTests::test_notifies_received_on_poll - ModuleNotFoundError: No module named &#x27;lib2to3&#x27;
FAILED psycopg2cffi/tests/psycopg2_tests/test_notify.py::NotifiesTests::test_notify_attributes - ModuleNotFoundError: No module named &#x27;lib2to3&#x27;
FAILED psycopg2cffi/tests/psycopg2_tests/test_notify.py::NotifiesTests::test_notify_object - ModuleNotFoundError: No module named &#x27;lib2to3&#x27;
FAILED psycopg2cffi/tests/psycopg2_tests/test_notify.py::NotifiesTests::test_notify_payload - ModuleNotFoundError: No module named &#x27;lib2to3&#x27;
==== 6 failed, 459 passed, 59 skipped, 2 deselected, 22 warnings in 15.20s =====
stopping postgresql
waiting for server to shut down....2026-01-12 07:47:04.540 UTC [300] LOG:  received fast shutdown request
2026-01-12 07:47:04.540 UTC [300] LOG:  aborting any active transactions
2026-01-12 07:47:04.575 UTC [300] LOG:  background worker &quot;logical replication launcher&quot; (PID 306) exited with exit code 1
2026-01-12 07:47:04.575 UTC [301] LOG:  shutting down
2026-01-12 07:47:04.576 UTC [301] LOG:  checkpoint starting: shutdown immediate
2026-01-12 07:47:04.609 UTC [301] LOG:  checkpoint complete: wrote 1155 buffers (7.0%); 0 WAL file(s) added, 0 removed, 0 recycled; write=0.027 s, sync=0.002 s, total=0.034 s; sync files=498, longest=0.001 s, average=0.001 s; distance=8543 kB, estimate=8543 kB; lsn=0/1D44648, redo lsn=0/1D44648
2026-01-12 07:47:04.621 UTC [300] LOG:  database system is shut down
 done
server stopped</pre>

python314Packages.odc-geo
<pre>E        +    where &lt;Geographic 2D CRS: EPSG:4326&gt;\nName: WGS 84\nAxis Info [ellipsoidal]:\n- Lat[north]: Geodetic latitude (degree)\n- Lon[ea...-180.0, -90.0, 180.0, 90.0)\nDatum: World Geodetic System 1984 ensemble\n- Ellipsoid: WGS 84\n- Prime Meridian: Greenwich\n = CRS(&#x27;GEOGCRS[&quot;WGS 84&quot;,ENSEMBLE[&quot;World Geodetic System 1984 ensemble&quot;,MEMBER[&quot;World Geodetic System 1984 (Transit)&quot;],ME...2925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;).proj
E        +      where CRS(&#x27;GEOGCRS[&quot;WGS 84&quot;,ENSEMBLE[&quot;World Geodetic System 1984 ensemble&quot;,MEMBER[&quot;World Geodetic System 1984 (Transit)&quot;],ME...2925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;) = GeoBox((8, 11), Affine(566047.0585719853, 0.0, -1698141.1757159557,\n       0.0, -566047.0585719852, 2264188.2342879414...925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;)).crs
E        +        where GeoBox((8, 11), Affine(566047.0585719853, 0.0, -1698141.1757159557,\n       0.0, -566047.0585719852, 2264188.2342879414...925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;)) = &lt;odc.geo._xr_interop.ODCExtensionDs object at 0xffff4c5bf470&gt;.geobox
E        +          where &lt;odc.geo._xr_interop.ODCExtensionDs object at 0xffff4c5bf470&gt; = &lt;xarray.Dataset&gt; Size: 540B\nDimensions:      (time: 1, y: 8, x: 11, dim_0: 3)\nCoordinates:\n  * time         (time) dat...     (time, y, x) uint16 176B dask.array&lt;chunksize=(1, 4, 4), meta=np.ndarray&gt;\n    c            (dim_0) int64 24B 2 3 4.odc

tests/test_xr_interop.py:499: AssertionError
=============================== warnings summary ===============================
tests/test_geom.py::test_gen_test_image_xy
  /build/source/odc/geo/testutils.py:122: RuntimeWarning: invalid value encountered in cast
    return a.astype(ii.dtype)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_xr_interop.py::test_xr_reproject[None-None] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[None-xx_time1] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[xx_chunks1-None] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[xx_chunks1-xx_time1] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[xx_chunks2-None] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[xx_chunks2-xx_time1] - assert None is not None
= 6 failed, 667 passed, 11 skipped, 79 deselected, 1 xfailed, 1 warning in 17.76s =</pre>

python314Packages.psycopg2cffi
<pre>
-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED psycopg2cffi/tests/psycopg2_tests/test_notify.py::NotifiesTests::test_many_notifies - ModuleNotFoundError: No module named &#x27;lib2to3&#x27;
FAILED psycopg2cffi/tests/psycopg2_tests/test_notify.py::NotifiesTests::test_notifies_received_on_execute - ModuleNotFoundError: No module named &#x27;lib2to3&#x27;
FAILED psycopg2cffi/tests/psycopg2_tests/test_notify.py::NotifiesTests::test_notifies_received_on_poll - ModuleNotFoundError: No module named &#x27;lib2to3&#x27;
FAILED psycopg2cffi/tests/psycopg2_tests/test_notify.py::NotifiesTests::test_notify_attributes - ModuleNotFoundError: No module named &#x27;lib2to3&#x27;
FAILED psycopg2cffi/tests/psycopg2_tests/test_notify.py::NotifiesTests::test_notify_object - ModuleNotFoundError: No module named &#x27;lib2to3&#x27;
FAILED psycopg2cffi/tests/psycopg2_tests/test_notify.py::NotifiesTests::test_notify_payload - ModuleNotFoundError: No module named &#x27;lib2to3&#x27;
==== 6 failed, 459 passed, 59 skipped, 2 deselected, 22 warnings in 17.25s =====
stopping postgresql
waiting for server to shut down....2026-01-12 07:46:41.062 UTC [300] LOG:  received fast shutdown request
2026-01-12 07:46:41.062 UTC [300] LOG:  aborting any active transactions
2026-01-12 07:46:41.064 UTC [300] LOG:  background worker &quot;logical replication launcher&quot; (PID 306) exited with exit code 1
2026-01-12 07:46:41.066 UTC [301] LOG:  shutting down
2026-01-12 07:46:41.066 UTC [301] LOG:  checkpoint starting: shutdown immediate
2026-01-12 07:46:41.097 UTC [301] LOG:  checkpoint complete: wrote 1155 buffers (7.0%); 0 WAL file(s) added, 0 removed, 0 recycled; write=0.023 s, sync=0.002 s, total=0.032 s; sync files=498, longest=0.001 s, average=0.001 s; distance=8543 kB, estimate=8543 kB; lsn=0/1D44648, redo lsn=0/1D44648
2026-01-12 07:46:41.111 UTC [300] LOG:  database system is shut down
 done
server stopped</pre>

python314Packages.wandb
<pre>Setting COVERAGE_FILE to /build/pytest-of-nixbld/pytest-0/popen-gw13/test_config_path_is_valid_abso0/tmpvppjpnfb/.coverage
=============================== warnings summary ===============================
../../nix/store/d6i0bjhwax4bwazvspan434zdmm6wndb-python3.14-pydantic-2.12.4/lib/python3.14/site-packages/pydantic/_internal/_generate_schema.py:2249: 41 warnings
  /nix/store/d6i0bjhwax4bwazvspan434zdmm6wndb-python3.14-pydantic-2.12.4/lib/python3.14/site-packages/pydantic/_internal/_generate_schema.py:2249: UnsupportedFieldAttributeWarning: The &#x27;repr&#x27; attribute with value False was provided to the `Field()` function, which has no effect in the context it was used. &#x27;repr&#x27; is field-specific metadata, and can only be attached to a model field using `Annotated` metadata or by assignment. This may have happened because an `Annotated` type alias using the `type` statement was used, or if the `Field()` function was attached to a single member of a union type.
    warnings.warn(

../../nix/store/d6i0bjhwax4bwazvspan434zdmm6wndb-python3.14-pydantic-2.12.4/lib/python3.14/site-packages/pydantic/_internal/_generate_schema.py:2249: 41 warnings
  /nix/store/d6i0bjhwax4bwazvspan434zdmm6wndb-python3.14-pydantic-2.12.4/lib/python3.14/site-packages/pydantic/_internal/_generate_schema.py:2249: UnsupportedFieldAttributeWarning: The &#x27;frozen&#x27; attribute with value True was provided to the `Field()` function, which has no effect in the context it was used. &#x27;frozen&#x27; is field-specific metadata, and can only be attached to a model field using `Annotated` metadata or by assignment. This may have happened because an `Annotated` type alias using the `type` statement was used, or if the `Field()` function was attached to a single member of a union type.
    warnings.warn(

tests/unit_tests/test_wandb_settings_old.py::test__global_path_env_var_exists_and_is_writable
  /build/source/tests/unit_tests/test_wandb_settings_old.py:33: PytestWarning: Value of environment variable WANDB_CONFIG_DIR type should be str, but got PosixPath(&#x27;/build/pytest-of-nixbld/pytest-0/popen-gw13/test__global_path_env_var_exis0/config&#x27;) (type: PosixPath); converted to str implicitly
    monkeypatch.setenv(&quot;WANDB_CONFIG_DIR&quot;, config_dir)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit_tests/test_torch.py::test_watch_parameters_torch_jit[parameters] - AttributeError: &#x27;Linear&#x27; object has no attribute &#x27;__annotations__&#x27;. Did you mean: &#x27;__annotate_func__&#x27;?
FAILED tests/unit_tests/test_torch.py::test_watch_parameters_torch_jit[all] - AttributeError: &#x27;Linear&#x27; object has no attribute &#x27;__annotations__&#x27;. Did you mean: &#x27;__annotate_func__&#x27;?
FAILED tests/unit_tests/test_torch.py::test_watch_graph_torch_jit - AttributeError: &#x27;Net&#x27; object has no attribute &#x27;__annotations__&#x27;. Did you mean: &#x27;__annotate_func__&#x27;?
= 3 failed, 1832 passed, 142 skipped, 3 xfailed, 5 xpassed, 83 warnings in 442.26s (0:07:22) =</pre>

supercell-wx
<pre>      |                                                                                                      ^~~~~~~~
/build/source/external/units/include/units/core.h:273:9: note: in expansion of macro &#x27;UNIT_ADD_LITERALS&#x27;
  273 |         UNIT_ADD_LITERALS(namespaceName, namePlural, abbreviation)
      |         ^~~~~~~~~~~~~~~~~
/build/source/external/units/include/units/angle.h:66:9: note: in expansion of macro &#x27;UNIT_ADD&#x27;
   66 |         UNIT_ADD(angle, turns, tr, conversion_factor&lt;std::ratio&lt;2&gt;, radians&lt;&gt;, std::ratio&lt;1&gt;&gt;)
      |         ^~~~~~~~
/build/source/external/units/include/units/angle.h: In function &#x27;constexpr units::angle::gradians&lt;double&gt; units::literals::operator&quot;&quot;_gon(long double)&#x27;:
/build/source/external/units/include/units/core.h:240:102: note: parameter passing for argument of type &#x27;units::unit&lt;units::angle::gradians_, double, units::linear_scale&gt;&#x27; when C++17 is enabled changed to match C++14 in GCC 10.1
  240 |                 constexpr namespaceName::namePlural&lt;double&gt; operator&quot;&quot;_##abbreviation(long double d) noexcept                                                          \
      |                                                                                                      ^~~~~~~~
/build/source/external/units/include/units/core.h:273:9: note: in expansion of macro &#x27;UNIT_ADD_LITERALS&#x27;
  273 |         UNIT_ADD_LITERALS(namespaceName, namePlural, abbreviation)
      |         ^~~~~~~~~~~~~~~~~
/build/source/external/units/include/units/angle.h:67:9: note: in expansion of macro &#x27;UNIT_ADD&#x27;
   67 |         UNIT_ADD(angle, gradians, gon, conversion_factor&lt;std::ratio&lt;1, 400&gt;, turns&lt;&gt;&gt;)
      |         ^~~~~~~~
[53/777] Building CXX object external/CMakeFiles/imgui.dir/imgui/imgui_widgets.cpp.o
[54/777] Building CXX object external/CMakeFiles/imgui.dir/imgui/imgui.cpp.o
ninja: build stopped: subcommand failed.</pre>
