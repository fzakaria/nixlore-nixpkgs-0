From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.psycopg: 3.2.19 -> 3.2.10
Date: Fri, 03 Oct 2025 10:42:45 +0000
Message-ID: <446989.c3365221319@nixpkgs.nixlore.dev>
In-Reply-To: <446989@nixpkgs.nixlore.dev>
References: <446989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446989#issuecomment-3365221319
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 446989`
Commit: `457ec30007005de877c7c1ac9d2faa8a44b7dda5`

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- netbox_4_1
- netbox_4_2
- picosnitch
- picosnitch.dist
- skytemple
- skytemple.dist

  :x: 31 packages failed to build:

- authentik
- beets-unstable (beetsPackages.beets-unstable)
- beets-unstable.dist (beetsPackages.beets-unstable.dist)
- beets-unstable.doc (beetsPackages.beets-unstable.doc)
- beets-unstable.man (beetsPackages.beets-unstable.man)
- open-webui
- open-webui.dist
- python312Packages.ax-platform
- python312Packages.ax-platform.dist
- python312Packages.geoarrow-pandas
- python312Packages.geoarrow-pandas.dist
- python312Packages.geoarrow-pyarrow
- python312Packages.geoarrow-pyarrow.dist
- python312Packages.moddb
- python312Packages.moddb.dist
- python312Packages.psnawp
- python312Packages.psnawp.dist
- python312Packages.pyrate-limiter
- python312Packages.pyrate-limiter.dist
- python312Packages.python-roborock
- python312Packages.python-roborock.dist
- python312Packages.sasmodels
- python312Packages.sasmodels.dist
- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python313Packages.geoarrow-pandas
- python313Packages.geoarrow-pandas.dist
- python313Packages.geoarrow-pyarrow
- python313Packages.geoarrow-pyarrow.dist
- python313Packages.sasmodels
- python313Packages.sasmodels.dist

  :white_check_mark: 842 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- apkleaks
- apkleaks.dist
- azure-cli-extensions.rdbms-connect
- azure-cli-extensions.rdbms-connect.dist
- beets (beetsPackages.beets, beetsPackages.beets-stable, python313Packages.beets)
- beets.dist (beetsPackages.beets-stable.dist, beetsPackages.beets.dist, python313Packages.beets.dist)
- beets.doc (beetsPackages.beets-stable.doc, beetsPackages.beets.doc, python313Packages.beets.doc)
- beets.man (beetsPackages.beets-stable.man, beetsPackages.beets.man, python313Packages.beets.man)
- calibre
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
- exo
- exo.dist
- flattenReferencesGraph
- flattenReferencesGraph.dist
- froide (python313Packages.froide)
- froide-govplan
- froide-govplan.dist
- froide.dist (python313Packages.froide.dist)
- glitchtip
- harlequin
- harlequin.dist
- home-assistant-component-tests.playstation_network
- home-assistant-component-tests.roborock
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
- multiqc
- multiqc.dist
- netbox (netbox_4_3)
- newelle
- nominatim
- nominatim.dist
- paperless-ngx
- paperless-ngx.dist
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- pgcli (python313Packages.pgcli)
- pgcli.dist (python313Packages.pgcli.dist)
- pianotrans
- pianotrans.dist
- piper-tts
- piper-tts.dist
- pitivi
- prowler
- prowler.dist
- py-wacz (python313Packages.wacz)
- py-wacz.dist (python313Packages.wacz.dist)
- python312Packages.altair
- python312Packages.altair.dist
- python312Packages.backtesting
- python312Packages.backtesting.dist
- python312Packages.beetcamp
- python312Packages.beetcamp.dist
- python312Packages.beets
- python312Packages.beets.dist
- python312Packages.beets.doc
- python312Packages.beets.man
- python312Packages.bokeh
- python312Packages.bokeh.dist
- python312Packages.bsuite
- python312Packages.bsuite.dist
- python312Packages.bumps
- python312Packages.bumps.dist
- python312Packages.chart-studio
- python312Packages.chart-studio.dist
- python312Packages.coiled
- python312Packages.coiled.dist
- python312Packages.compressai
- python312Packages.compressai.dist
- python312Packages.crewai
- python312Packages.crewai.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.dash
- python312Packages.dash-bootstrap-components
- python312Packages.dash-bootstrap-components.dist
- python312Packages.dash-bootstrap-templates
- python312Packages.dash-bootstrap-templates.dist
- python312Packages.dash.dist
- python312Packages.django-pgactivity
- python312Packages.django-pgactivity.dist
- python312Packages.django-pglock
- python312Packages.django-pglock.dist
- python312Packages.django-postgres-partition
- python312Packages.django-postgres-partition.dist
- python312Packages.django-tenants
- python312Packages.django-tenants.dist
- python312Packages.dm-sonnet
- python312Packages.dm-sonnet.dist
- python312Packages.energyflow
- python312Packages.energyflow.dist
- python312Packages.experiment-utilities
- python312Packages.experiment-utilities.dist
- python312Packages.explorerscript
- python312Packages.explorerscript.dist
- python312Packages.fastai
- python312Packages.fastai.dist
- python312Packages.fmpy
- python312Packages.fmpy.dist
- python312Packages.folium
- python312Packages.folium.dist
- python312Packages.formulaic
- python312Packages.formulaic.dist
- python312Packages.frictionless
- python312Packages.frictionless.dist
- python312Packages.froide
- python312Packages.froide.dist
- python312Packages.geodatasets
- python312Packages.geodatasets.dist
- python312Packages.geopandas
- python312Packages.geopandas.dist
- python312Packages.geoparquet
- python312Packages.geoparquet.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
- python312Packages.harlequin-postgres
- python312Packages.harlequin-postgres.dist
- python312Packages.heudiconv
- python312Packages.heudiconv.dist
- python312Packages.holistic-trace-analysis
- python312Packages.holistic-trace-analysis.dist
- python312Packages.holoviews
- python312Packages.holoviews.dist
- python312Packages.hvplot
- python312Packages.hvplot.dist
- python312Packages.igraph
- python312Packages.igraph.dist
- python312Packages.inequality
- python312Packages.inequality.dist
- python312Packages.intake
- python312Packages.intake.dist
- python312Packages.iplotx
- python312Packages.iplotx.dist
- python312Packages.itables
- python312Packages.itables.dist
- python312Packages.k-diffusion
- python312Packages.k-diffusion.dist
- python312Packages.kmapper
- python312Packages.kmapper.dist
- python312Packages.kokoro
- python312Packages.kokoro.dist
- python312Packages.langgraph
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-postgres.dist
- python312Packages.langgraph-cli
- python312Packages.langgraph-cli.dist
- python312Packages.langgraph-prebuilt
- python312Packages.langgraph-prebuilt.dist
- python312Packages.langgraph-runtime-inmem
- python312Packages.langgraph-runtime-inmem.dist
- python312Packages.langgraph.dist
- python312Packages.layoutparser
- python312Packages.layoutparser.dist
- python312Packages.leidenalg
- python312Packages.leidenalg.dist
- python312Packages.libpysal
- python312Packages.libpysal.dist
- python312Packages.librosa
- python312Packages.librosa.dist
- python312Packages.lida
- python312Packages.lida.dist
- python312Packages.lifelines
- python312Packages.lifelines.dist
- python312Packages.linearmodels
- python312Packages.linearmodels.dist
- python312Packages.livelossplot
- python312Packages.livelossplot.dist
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
- python312Packages.llama-index-readers-docling
- python312Packages.llama-index-readers-docling.dist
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
- python312Packages.mapclassify
- python312Packages.mapclassify.dist
- python312Packages.marimo
- python312Packages.marimo.dist
- python312Packages.mayim
- python312Packages.mayim.dist
- python312Packages.meshtastic
- python312Packages.meshtastic.dist
- python312Packages.mlcroissant
- python312Packages.mlcroissant.dist
- python312Packages.momepy
- python312Packages.momepy.dist
- python312Packages.msticpy
- python312Packages.msticpy.dist
- python312Packages.narwhals
- python312Packages.narwhals.dist
- python312Packages.nbsmoke
- python312Packages.nbsmoke.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-interface-synchronization
- python312Packages.netbox-interface-synchronization.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-qrcode
- python312Packages.netbox-qrcode.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-routing
- python312Packages.netbox-routing.dist
- python312Packages.neurokit2
- python312Packages.neurokit2.dist
- python312Packages.niaarm
- python312Packages.niaarm.dist
- python312Packages.nipype
- python312Packages.nipype.dist
- python312Packages.niworkflows
- python312Packages.niworkflows.dist
- python312Packages.nominatim-api
- python312Packages.nominatim-api.dist
- python312Packages.odc-geo
- python312Packages.odc-geo.dist
- python312Packages.odc-loader
- python312Packages.odc-loader.dist
- python312Packages.odc-stac
- python312Packages.odc-stac.dist
- python312Packages.optuna
- python312Packages.optuna-dashboard
- python312Packages.optuna-dashboard.dist
- python312Packages.optuna.dist
- python312Packages.osmnx
- python312Packages.osmnx.dist
- python312Packages.pandantic
- python312Packages.pandantic.dist
- python312Packages.pandas-stubs
- python312Packages.pandas-stubs.dist
- python312Packages.pandera
- python312Packages.pandera.dist
- python312Packages.panel
- python312Packages.panel.dist
- python312Packages.pdfplumber
- python312Packages.pdfplumber.dist
- python312Packages.pgcli
- python312Packages.pgcli.dist
- python312Packages.pgspecial
- python312Packages.pgspecial.dist
- python312Packages.pgvector
- python312Packages.pgvector.dist
- python312Packages.piano-transcription-inference
- python312Packages.piano-transcription-inference.dist
- python312Packages.plopp
- python312Packages.plopp.dist
- python312Packages.plotly
- python312Packages.plotly.dist
- python312Packages.plotnine
- python312Packages.plotnine.dist
- python312Packages.psycopg
- python312Packages.psycopg-c
- python312Packages.psycopg-c.dist
- python312Packages.psycopg-pool
- python312Packages.psycopg-pool.dist
- python312Packages.psycopg.dist
- python312Packages.psycopg.doc
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pyannote-pipeline
- python312Packages.pyannote-pipeline.dist
- python312Packages.pybids
- python312Packages.pybids.dist
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.pyreadstat
- python312Packages.pyreadstat.dist
- python312Packages.pytest-postgresql
- python312Packages.pytest-postgresql.dist
- python312Packages.reflex
- python312Packages.reflex-chakra
- python312Packages.reflex-chakra.dist
- python312Packages.reflex.dist
- python312Packages.resampy
- python312Packages.resampy.dist
- python312Packages.scikit-tda
- python312Packages.scikit-tda.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.shiny
- python312Packages.shiny.dist
- python312Packages.skops
- python312Packages.skops.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.skytemple-dtef
- python312Packages.skytemple-dtef.dist
- python312Packages.skytemple-files
- python312Packages.skytemple-files.dist
- python312Packages.skytemple-ssb-debugger
- python312Packages.skytemple-ssb-debugger.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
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
- python312Packages.sqlframe
- python312Packages.sqlframe.dist
- python312Packages.st-pages
- python312Packages.st-pages.dist
- python312Packages.streamlit
- python312Packages.streamlit.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- python312Packages.svgdigitizer
- python312Packages.svgdigitizer.dist
- python312Packages.swh-auth
- python312Packages.swh-auth.dist
- python312Packages.swh-core
- python312Packages.swh-core.dist
- python312Packages.swh-export
- python312Packages.swh-export.dist
- python312Packages.swh-journal
- python312Packages.swh-journal.dist
- python312Packages.swh-objstorage
- python312Packages.swh-objstorage.dist
- python312Packages.swh-scanner
- python312Packages.swh-scanner.dist
- python312Packages.swh-scheduler
- python312Packages.swh-scheduler.dist
- python312Packages.swh-storage
- python312Packages.swh-storage.dist
- python312Packages.swh-web-client
- python312Packages.swh-web-client.dist
- python312Packages.synergy
- python312Packages.synergy.dist
- python312Packages.templateflow
- python312Packages.templateflow.dist
- python312Packages.tensorflow-datasets
- python312Packages.tensorflow-datasets.dist
- python312Packages.textacy
- python312Packages.textacy.dist
- python312Packages.textnets
- python312Packages.textnets.dist
- python312Packages.tinygrad
- python312Packages.tinygrad.dist
- python312Packages.torch-audiomentations
- python312Packages.torch-audiomentations.dist
- python312Packages.torchcrepe
- python312Packages.torchcrepe.dist
- python312Packages.torchlibrosa
- python312Packages.torchlibrosa.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python312Packages.vega
- python312Packages.vega.dist
- python312Packages.wacz
- python312Packages.wacz.dist
- python312Packages.wandb
- python312Packages.wandb.dist
- python312Packages.whisperx
- python312Packages.whisperx.dist
- python312Packages.wktutils
- python312Packages.wktutils.dist
- python313Packages.altair
- python313Packages.altair.dist
- python313Packages.backtesting
- python313Packages.backtesting.dist
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python313Packages.bokeh
- python313Packages.bokeh.dist
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.bumps
- python313Packages.bumps.dist
- python313Packages.chart-studio
- python313Packages.chart-studio.dist
- python313Packages.coiled
- python313Packages.coiled.dist
- python313Packages.compressai
- python313Packages.compressai.dist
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
- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.fmpy
- python313Packages.fmpy.dist
- python313Packages.folium
- python313Packages.folium.dist
- python313Packages.formulaic
- python313Packages.formulaic.dist
- python313Packages.frictionless
- python313Packages.frictionless.dist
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
- python313Packages.libpysal
- python313Packages.libpysal.dist
- python313Packages.librosa
- python313Packages.librosa.dist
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
- python313Packages.llama-index-readers-docling
- python313Packages.llama-index-readers-docling.dist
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
- python313Packages.odc-geo
- python313Packages.odc-geo.dist
- python313Packages.odc-loader
- python313Packages.odc-loader.dist
- python313Packages.odc-stac
- python313Packages.odc-stac.dist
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
- python313Packages.piano-transcription-inference
- python313Packages.piano-transcription-inference.dist
- python313Packages.plopp
- python313Packages.plopp.dist
- python313Packages.plotly
- python313Packages.plotly.dist
- python313Packages.plotnine
- python313Packages.plotnine.dist
- python313Packages.psnawp
- python313Packages.psnawp.dist
- python313Packages.psycopg
- python313Packages.psycopg-c
- python313Packages.psycopg-c.dist
- python313Packages.psycopg-pool
- python313Packages.psycopg-pool.dist
- python313Packages.psycopg.dist
- python313Packages.psycopg.doc
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
- python313Packages.pybids
- python313Packages.pybids.dist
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
- python313Packages.resampy
- python313Packages.resampy.dist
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
- streamlit.dist (python313Packages.streamlit.dist)
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist
- python313Packages.swh-auth
- python313Packages.swh-auth.dist
- python313Packages.swh-core
- python313Packages.swh-core.dist
- python313Packages.swh-journal
- python313Packages.swh-journal.dist
- python313Packages.swh-scanner
- python313Packages.swh-scanner.dist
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
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.torch-audiomentations
- python313Packages.torch-audiomentations.dist
- python313Packages.torchcrepe
- python313Packages.torchcrepe.dist
- python313Packages.torchlibrosa
- python313Packages.torchlibrosa.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python313Packages.vega
- python313Packages.vega.dist
- python313Packages.wandb
- python313Packages.wandb.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python313Packages.wktutils
- python313Packages.wktutils.dist
- quark-engine
- quark-engine.dist
- rembg
- rembg.dist
- supercell-wx
- supergee
- theharvester
- theharvester.dist
- tocpdf
- tocpdf.dist
- tts
- tts.dist
- unbook
- unstructured-api
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wyoming-piper
- wyoming-piper.dist

---

Error logs: `x86_64-linux`

beets-unstable
<pre>play                                                            play
playlist                                                        playlist
plexupdate                                                      plexupdate
random                                                          random
replace                                                       &lt;
replaygain                                                      replaygain
rewrite                                                         rewrite
scrub                                                           scrub
smartplaylist                                                   smartplaylist
sonosupdate                                                     sonosupdate
spotify                                                         spotify
subsonicplaylist                                                subsonicplaylist
subsonicupdate                                                  subsonicupdate
substitute                                                      substitute
the                                                             the
thumbnails                                                      thumbnails
types                                                           types
unimported                                                      unimported
web                                                             web
zero                                                            zero</pre>

python312Packages.ax-platform
<pre>  )
) is not an instance of &lt;class &#x27;gpytorch.kernels.scale_kernel.ScaleKernel&#x27;&gt;
FAILED ax/models/tests/test_botorch_defaults.py::BotorchDefaultsTest::test_get_model - AttributeError: &#x27;MultiTaskGP&#x27; object has no attribute &#x27;task_covar_module&#x27;. Did you mean: &#x27;covar_module&#x27;?
FAILED ax/models/tests/test_botorch_defaults.py::BotorchDefaultsTest::test_pass_customized_prior - AttributeError: &#x27;ProductKernel&#x27; object has no attribute &#x27;base_kernel&#x27;
FAILED ax/models/tests/test_botorch_model.py::LegacyBoTorchGeneratorTest::test_fixed_prior_LegacyBoTorchGenerator - AttributeError: &#x27;ProductKernel&#x27; object has no attribute &#x27;base_kernel&#x27;
FAILED ax/models/torch/tests/test_acquisition.py::AcquisitionTest::test_optimize_acqf_discrete_too_many_choices - AttributeError: &#x27;list&#x27; object has no attribute &#x27;items&#x27;
FAILED ax/models/torch/tests/test_acquisition.py::AcquisitionTest::test_optimize_acqf_mixed_alternating - AttributeError: &#x27;list&#x27; object has no attribute &#x27;items&#x27;
FAILED ax/models/torch/tests/test_surrogate.py::SurrogateTest::test_construct_model - AssertionError: 6 != 4
FAILED ax/models/torch/tests/test_surrogate.py::SurrogateTest::test_fit_multiple_model_configs - AssertionError: ProductKernel(
  (kernels): ModuleList(
    (0): LinearKernel(
      (raw_variance_constraint): Positive()
    )
    (1): IndexKernel(
      (raw_var_constraint): Positive()
    )
  )
) is not an instance of &lt;class &#x27;gpytorch.kernels.linear_kernel.LinearKernel&#x27;&gt;
FAILED ax/utils/testing/tests/test_mock.py::TestMock::test_mixed_optimizer_mocks - AttributeError: &#x27;list&#x27; object has no attribute &#x27;items&#x27;
== 12 failed, 1348 passed, 99 deselected, 9000 warnings in 1813.28s (0:30:13) ==</pre>

python312Packages.pyrate-limiter
<pre>starting redis
waiting for redis to be ready
Could not connect to Valkey at /build/run/redis.sock: No such file or directory
pytest flags: -m pytest -k not\ \(test_limiter_01\) --numprocesses=10
============================= test session starts ==============================
platform linux -- Python 3.12.11, pytest-8.4.1, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
plugins: asyncio-1.1.0, xdist-3.8.0
asyncio: mode=Mode.AUTO, asyncio_default_fixture_loop_scope=function, asyncio_default_test_loop_scope=function
10 workers [613 items]  1m
........................................................................ [ 11%]
........................................................................ [ 23%]
........................................................................ [ 35%]
........................................................................ [ 46%]
........................................................................ [ 58%]
........................................................................ [ 70%]
........................................................................ [ 82%]
........................................................................ [ 93%]
...................................</pre>

python312Packages.sasmodels
<pre>Running phase: unpackPhase
unpacking source archive /nix/store/9lns6mx64m304m6g18j4k0q7m3fj62fk-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/sesansdemo.py&quot;
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

Traceback (most recent call last):
  File &quot;/nix/store/bzvrg3w5fl6814rw2q4fly92pz53mdq8-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_impl.py&quot;, line 402, in _call_hook
    raise BackendUnavailable(
pyproject_hooks._impl.BackendUnavailable: Cannot import &#x27;hatchling.build&#x27;

ERROR Backend &#x27;hatchling.build&#x27; is not available.</pre>

python313Packages.ax-platform
<pre>  )
) is not an instance of &lt;class &#x27;gpytorch.kernels.scale_kernel.ScaleKernel&#x27;&gt;
FAILED ax/models/tests/test_botorch_defaults.py::BotorchDefaultsTest::test_get_model - AttributeError: &#x27;MultiTaskGP&#x27; object has no attribute &#x27;task_covar_module&#x27;. Did you mean: &#x27;covar_module&#x27;?
FAILED ax/models/tests/test_botorch_defaults.py::BotorchDefaultsTest::test_pass_customized_prior - AttributeError: &#x27;ProductKernel&#x27; object has no attribute &#x27;base_kernel&#x27;
FAILED ax/models/tests/test_botorch_model.py::LegacyBoTorchGeneratorTest::test_fixed_prior_LegacyBoTorchGenerator - AttributeError: &#x27;ProductKernel&#x27; object has no attribute &#x27;base_kernel&#x27;
FAILED ax/models/torch/tests/test_acquisition.py::AcquisitionTest::test_optimize_acqf_discrete_too_many_choices - AttributeError: &#x27;list&#x27; object has no attribute &#x27;items&#x27;
FAILED ax/models/torch/tests/test_acquisition.py::AcquisitionTest::test_optimize_acqf_mixed_alternating - AttributeError: &#x27;list&#x27; object has no attribute &#x27;items&#x27;
FAILED ax/models/torch/tests/test_surrogate.py::SurrogateTest::test_construct_model - AssertionError: 6 != 4
FAILED ax/models/torch/tests/test_surrogate.py::SurrogateTest::test_fit_multiple_model_configs - AssertionError: ProductKernel(
  (kernels): ModuleList(
    (0): LinearKernel(
      (raw_variance_constraint): Positive()
    )
    (1): IndexKernel(
      (raw_var_constraint): Positive()
    )
  )
) is not an instance of &lt;class &#x27;gpytorch.kernels.linear_kernel.LinearKernel&#x27;&gt;
FAILED ax/utils/testing/tests/test_mock.py::TestMock::test_mixed_optimizer_mocks - AttributeError: &#x27;list&#x27; object has no attribute &#x27;items&#x27;
== 12 failed, 1348 passed, 99 deselected, 9004 warnings in 1259.80s (0:20:59) ==</pre>

python313Packages.sasmodels
<pre>source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/sesansdemo.py&quot;
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

Traceback (most recent call last):
  File &quot;/nix/store/g5f076y19h1z7gbggv0kg3ssm0llqmzy-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_impl.py&quot;, line 402, in _call_hook
    raise BackendUnavailable(
    ...&lt;4 lines&gt;...
    )
pyproject_hooks._impl.BackendUnavailable: Cannot import &#x27;hatchling.build&#x27;

ERROR Backend &#x27;hatchling.build&#x27; is not available.</pre>
