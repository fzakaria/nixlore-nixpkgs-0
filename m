From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] python3Packages.requests-hardened: init at 1.2.0
Date: Mon, 09 Mar 2026 03:24:51 +0000
Message-ID: <497929.c4020848942@nixpkgs.nixlore.dev>
In-Reply-To: <497929@nixpkgs.nixlore.dev>
References: <497929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497929#issuecomment-4020848942
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 497929`
Commit: `70f76cb8d7801c7e9bd485989491b37e92f6ad3e`

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- netbox_4_2
- netbox_4_3

  :x: 43 packages failed to build:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- paperless-ngx
- paperless-ngx.dist
- python312Packages.ax-platform
- python312Packages.ax-platform.dist
- python312Packages.compressai
- python312Packages.compressai.dist
- python312Packages.k-diffusion
- python312Packages.k-diffusion.dist
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-huggingface.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python313Packages.compressai
- python313Packages.compressai.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- tts
- tts.dist
- unstructured-api
- whisper-ctranslate2
- whisper-ctranslate2.dist

  :white_check_mark: 601 packages built:

- aider-chat-with-browser
- aider-chat-with-browser.dist
- apkleaks
- apkleaks.dist
- azure-cli-extensions.rdbms-connect
- azure-cli-extensions.rdbms-connect.dist
- checkov
- checkov.dist
- cve-bin-tool
- cve-bin-tool.dist
- das
- das.dist
- deeptools
- deeptools.dist
- flattenReferencesGraph
- flattenReferencesGraph.dist
- froide-govplan
- froide-govplan.dist
- glitchtip
- harlequin
- harlequin.dist
- jadx
- marimo (python313Packages.marimo)
- marimo.dist (python313Packages.marimo.dist)
- multiqc
- multiqc.dist
- netbox (netbox_4_4)
- nominatim
- nominatim.dist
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
- python312Packages.altair
- python312Packages.altair.dist
- python312Packages.backtesting
- python312Packages.backtesting.dist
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
- python312Packages.energyflow
- python312Packages.energyflow.dist
- python312Packages.experiment-utilities
- python312Packages.experiment-utilities.dist
- python312Packages.explorerscript
- python312Packages.explorerscript.dist
- python312Packages.fastai
- python312Packages.fastai.dist
- python312Packages.folium
- python312Packages.folium.dist
- python312Packages.formulaic
- python312Packages.formulaic.dist
- python312Packages.frictionless
- python312Packages.frictionless.dist
- python312Packages.geoarrow-pyarrow
- python312Packages.geoarrow-pyarrow.dist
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
- python312Packages.kmapper
- python312Packages.kmapper.dist
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-postgres.dist
- python312Packages.layoutparser
- python312Packages.layoutparser.dist
- python312Packages.leidenalg
- python312Packages.leidenalg.dist
- python312Packages.libpysal
- python312Packages.libpysal.dist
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
- python312Packages.mapclassify
- python312Packages.mapclassify.dist
- python312Packages.marimo
- python312Packages.marimo.dist
- python312Packages.mayim
- python312Packages.mayim.dist
- python312Packages.mlcroissant
- python312Packages.mlcroissant.dist
- python312Packages.moddb
- python312Packages.moddb.dist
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
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-routing
- python312Packages.netbox-routing.dist
- python312Packages.neurokit2
- python312Packages.neurokit2.dist
- python312Packages.niaarm
- python312Packages.niaarm.dist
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
- python312Packages.plotly
- python312Packages.plotly.dist
- python312Packages.plotnine
- python312Packages.plotnine.dist
- python312Packages.pproxy
- python312Packages.pproxy.dist
- python312Packages.psnawp
- python312Packages.psnawp.dist
- python312Packages.psycopg
- python312Packages.psycopg.dist
- python312Packages.psycopg.doc
- python312Packages.pyannote-pipeline
- python312Packages.pyannote-pipeline.dist
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.pyrate-limiter
- python312Packages.pyrate-limiter.dist
- python312Packages.pyreadstat
- python312Packages.pyreadstat.dist
- python312Packages.pytest-postgresql
- python312Packages.pytest-postgresql.dist
- python312Packages.python-roborock
- python312Packages.python-roborock.dist
- python312Packages.reflex
- python312Packages.reflex-chakra
- python312Packages.reflex-chakra.dist
- python312Packages.reflex.dist
- python312Packages.requests-hardened
- python312Packages.requests-hardened.dist
- python312Packages.sasmodels
- python312Packages.sasmodels.dist
- python312Packages.scikit-tda
- python312Packages.scikit-tda.dist
- python312Packages.shiny
- python312Packages.shiny.dist
- python312Packages.skops
- python312Packages.skops.dist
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
- python312Packages.synergy
- python312Packages.synergy.dist
- python312Packages.textacy
- python312Packages.textacy.dist
- python312Packages.textnets
- python312Packages.textnets.dist
- python312Packages.vega
- python312Packages.vega.dist
- python312Packages.wacz
- python312Packages.wacz.dist
- python312Packages.wandb
- python312Packages.wandb.dist
- python312Packages.wktutils
- python312Packages.wktutils.dist
- python313Packages.altair
- python313Packages.altair.dist
- python313Packages.backtesting
- python313Packages.backtesting.dist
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
- python313Packages.energyflow
- python313Packages.energyflow.dist
- python313Packages.experiment-utilities
- python313Packages.experiment-utilities.dist
- python313Packages.explorerscript
- python313Packages.explorerscript.dist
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
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-postgres.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.leidenalg
- python313Packages.leidenalg.dist
- python313Packages.libpysal
- python313Packages.libpysal.dist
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
- python313Packages.mapclassify
- python313Packages.mapclassify.dist
- python313Packages.mayim
- python313Packages.mayim.dist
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
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-floorplan-plugin
- python313Packages.netbox-floorplan-plugin.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python313Packages.neurokit2
- python313Packages.neurokit2.dist
- python313Packages.niaarm
- python313Packages.niaarm.dist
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
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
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
- python313Packages.requests-hardened
- python313Packages.requests-hardened.dist
- python313Packages.sasmodels
- python313Packages.sasmodels.dist
- python313Packages.scikit-tda
- python313Packages.scikit-tda.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- python313Packages.skops
- python313Packages.skops.dist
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
- python313Packages.sqlframe
- python313Packages.sqlframe.dist
- python313Packages.st-pages
- python313Packages.st-pages.dist
- streamlit (python313Packages.streamlit)
- streamlit.dist (python313Packages.streamlit.dist)
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist
- python313Packages.synergy
- python313Packages.synergy.dist
- python313Packages.textacy
- python313Packages.textacy.dist
- python313Packages.textnets
- python313Packages.textnets.dist
- python313Packages.vega
- python313Packages.vega.dist
- python313Packages.wandb
- python313Packages.wandb.dist
- python313Packages.wktutils
- python313Packages.wktutils.dist
- quark-engine
- quark-engine.dist
- theharvester
- theharvester.dist
- tocpdf
- tocpdf.dist

---

Error logs: `aarch64-darwin`

lasuite-docs
<pre>    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 919, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 879, in _load_backward_compatible
  File &quot;/nix/store/aw5yyv14hm4frjv3c8ydap6jhv0k2a63-python3.13-django-configurations-2.5.1/lib/python3.13/site-packages/configurations/importer.py&quot;, line 152, in load_module
    self.spec.loader.exec_module(mod)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/var/nix/builds/nix-54967-2829970823/source/src/backend/impress/settings.py&quot;, line 1019, in &lt;module&gt;
    class Production(Base):
    ...&lt;74 lines&gt;...
        }
  File &quot;/nix/var/nix/builds/nix-54967-2829970823/source/src/backend/impress/settings.py&quot;, line 1034, in Production
    gethostbyname(gethostname()),
    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^
socket.gaierror: [Errno 8] nodename nor servname provided, or not known</pre>

lasuite-meet
<pre>    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 919, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 879, in _load_backward_compatible
  File &quot;/nix/store/aw5yyv14hm4frjv3c8ydap6jhv0k2a63-python3.13-django-configurations-2.5.1/lib/python3.13/site-packages/configurations/importer.py&quot;, line 152, in load_module
    self.spec.loader.exec_module(mod)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/var/nix/builds/nix-54967-2829970824/source/src/backend/meet/settings.py&quot;, line 860, in &lt;module&gt;
    class Production(Base):
    ...&lt;61 lines&gt;...
        }
  File &quot;/nix/var/nix/builds/nix-54967-2829970824/source/src/backend/meet/settings.py&quot;, line 872, in Production
    gethostbyname(gethostname()),
    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^
socket.gaierror: [Errno 8] nodename nor servname provided, or not known</pre>

python313Packages.ax-platform
<pre>adding &#x27;website/static/img/dice-solid.svg&#x27;
adding &#x27;website/static/img/favicon.png&#x27;
adding &#x27;website/static/img/meta_opensource_logo_negative.svg&#x27;
adding &#x27;website/static/img/oss_logo.png&#x27;
adding &#x27;website/static/img/th-large-solid.svg&#x27;
adding &#x27;website/static/img/favicon/favicon.ico&#x27;
adding &#x27;website/static/js/plotUtils.js&#x27;
adding &#x27;ax_platform-1.2.0.dist-info/METADATA&#x27;
adding &#x27;ax_platform-1.2.0.dist-info/WHEEL&#x27;
adding &#x27;ax_platform-1.2.0.dist-info/top_level.txt&#x27;
adding &#x27;ax_platform-1.2.0.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built ax_platform-1.2.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for ax_platform-1.2.0-py3-none-any.whl
  - botorch&lt;0.16.1dev9999,&gt;=0.16.0 not satisfied by version 0.16.1</pre>
