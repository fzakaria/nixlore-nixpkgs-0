From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.google-cloud-kms: 3.4.1 -> 3.5.1
Date: Mon, 18 Aug 2025 23:04:46 +0000
Message-ID: <434799.c3198676590@nixpkgs.nixlore.dev>
In-Reply-To: <434799@nixpkgs.nixlore.dev>
References: <434799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434799#issuecomment-3198676590
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 434799`
Commit: `5370cb4a5cf7c32235b70e39ded3d54a0561be0e`

---
### `aarch64-darwin`

  :x: 54 packages failed to build:

- dvc (python313Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python313Packages.dvc.dist)
- python312Packages.holoviews
- python312Packages.holoviews.dist
- python312Packages.hvplot
- python312Packages.hvplot.dist
- python312Packages.intake
- python312Packages.intake.dist
- python312Packages.lifelines
- python312Packages.lifelines.dist
- python312Packages.nbsmoke
- python312Packages.nbsmoke.dist
- python313Packages.celery
- python313Packages.celery-batches
- python313Packages.celery-batches.dist
- python313Packages.celery-redbeat
- python313Packages.celery-redbeat.dist
- python313Packages.celery-singleton
- python313Packages.celery-singleton.dist
- python313Packages.celery.dist
- python313Packages.compressai
- python313Packages.compressai.dist
- python313Packages.django-celery-beat
- python313Packages.django-celery-beat.dist
- python313Packages.django-celery-email
- python313Packages.django-celery-email.dist
- python313Packages.django-celery-results
- python313Packages.django-celery-results.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- python313Packages.django-google-analytics-app
- python313Packages.django-google-analytics-app.dist
- python313Packages.django-health-check
- python313Packages.django-health-check.dist
- python313Packages.django-raster
- python313Packages.django-raster.dist
- python313Packages.djmail
- python313Packages.djmail.dist
- python313Packages.dvc-hdfs
- python313Packages.dvc-hdfs.dist
- python313Packages.dvc-task
- python313Packages.dvc-task.dist
- python313Packages.dvclive
- python313Packages.dvclive.dist
- python313Packages.flower
- python313Packages.flower.dist
- python313Packages.lifelines
- python313Packages.lifelines.dist
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.opentelemetry-instrumentation-celery.dist
- python313Packages.tenant-schemas-celery
- python313Packages.tenant-schemas-celery.dist

  :white_check_mark: 699 packages built:

- acquire (python313Packages.acquire)
- acquire.dist (python313Packages.acquire.dist)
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
- barman
- barman.dist
- beets (beetsPackages.beets, beetsPackages.beets-stable)
- beets-unstable (beetsPackages.beets-unstable)
- beets-unstable.dist (beetsPackages.beets-unstable.dist)
- beets-unstable.doc (beetsPackages.beets-unstable.doc)
- beets-unstable.man (beetsPackages.beets-unstable.man)
- beets.dist (beetsPackages.beets-stable.dist, beetsPackages.beets.dist)
- beets.doc (beetsPackages.beets-stable.doc, beetsPackages.beets.doc)
- beets.man (beetsPackages.beets-stable.man, beetsPackages.beets.man)
- browsr
- browsr.dist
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
- harlequin
- harlequin.dist
- jadx
- litellm
- litellm.dist
- marimo (python313Packages.marimo)
- marimo.dist (python313Packages.marimo.dist)
- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
- multiqc
- multiqc.dist
- mycli
- mycli.dist
- netbox (netbox_4_3)
- open-webui
- open-webui.dist
- pianotrans
- pianotrans.dist
- prowler
- prowler.dist
- py-wacz (python313Packages.wacz)
- py-wacz.dist (python313Packages.wacz.dist)
- python312Packages.altair
- python312Packages.altair.dist
- python312Packages.ax-platform
- python312Packages.ax-platform.dist
- python312Packages.backtesting
- python312Packages.backtesting.dist
- python312Packages.bash-kernel
- python312Packages.bash-kernel.dist
- python312Packages.bokeh
- python312Packages.bokeh.dist
- python312Packages.bytewax
- python312Packages.bytewax.dist
- python312Packages.celery
- python312Packages.celery-batches
- python312Packages.celery-batches.dist
- python312Packages.celery-redbeat
- python312Packages.celery-redbeat.dist
- python312Packages.celery-singleton
- python312Packages.celery-singleton.dist
- python312Packages.celery.dist
- python312Packages.chart-studio
- python312Packages.chart-studio.dist
- python312Packages.cloudpathlib
- python312Packages.cloudpathlib.dist
- python312Packages.coffea
- python312Packages.coffea.dist
- python312Packages.coiled
- python312Packages.coiled.dist
- python312Packages.compressai
- python312Packages.compressai.dist
- python312Packages.confluent-kafka
- python312Packages.confluent-kafka.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.dash
- python312Packages.dash-bootstrap-components
- python312Packages.dash-bootstrap-components.dist
- python312Packages.dash-bootstrap-templates
- python312Packages.dash-bootstrap-templates.dist
- python312Packages.dash.dist
- python312Packages.dbt-bigquery
- python312Packages.dbt-bigquery.dist
- python312Packages.dissect-cobaltstrike
- python312Packages.dissect-cobaltstrike.dist
- python312Packages.django-celery-beat
- python312Packages.django-celery-beat.dist
- python312Packages.django-celery-email
- python312Packages.django-celery-email.dist
- python312Packages.django-celery-results
- python312Packages.django-celery-results.dist
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python312Packages.django-google-analytics-app
- python312Packages.django-google-analytics-app.dist
- python312Packages.django-health-check
- python312Packages.django-health-check.dist
- python312Packages.django-raster
- python312Packages.django-raster.dist
- python312Packages.django-storages
- python312Packages.django-storages.dist
- python312Packages.djmail
- python312Packages.djmail.dist
- python312Packages.duckdb
- python312Packages.duckdb-engine
- python312Packages.duckdb-engine.dist
- python312Packages.duckdb.dist
- python312Packages.dvc
- python312Packages.dvc-gs
- python312Packages.dvc-gs.dist
- python312Packages.dvc-hdfs
- python312Packages.dvc-hdfs.dist
- python312Packages.dvc-task
- python312Packages.dvc-task.dist
- python312Packages.dvc.dist
- python312Packages.dvclive
- python312Packages.dvclive.dist
- python312Packages.energyflow
- python312Packages.energyflow.dist
- python312Packages.experiment-utilities
- python312Packages.experiment-utilities.dist
- python312Packages.explorerscript
- python312Packages.explorerscript.dist
- python312Packages.fastai
- python312Packages.fastai.dist
- python312Packages.fastjet
- python312Packages.fastjet.dist
- python312Packages.filedepot
- python312Packages.filedepot.dist
- python312Packages.firebase-admin
- python312Packages.firebase-admin.dist
- python312Packages.flow-record
- python312Packages.flow-record.dist
- python312Packages.flower
- python312Packages.flower.dist
- python312Packages.formulaic
- python312Packages.formulaic.dist
- python312Packages.frictionless
- python312Packages.frictionless.dist
- python312Packages.gcp-storage-emulator
- python312Packages.gcp-storage-emulator.dist
- python312Packages.gcsfs
- python312Packages.gcsfs.dist
- python312Packages.google-cloud-automl
- python312Packages.google-cloud-automl.dist
- python312Packages.google-cloud-bigquery
- python312Packages.google-cloud-bigquery.dist
- python312Packages.google-cloud-kms
- python312Packages.google-cloud-kms.dist
- python312Packages.google-cloud-storage
- python312Packages.google-cloud-storage.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
- python312Packages.harlequin-bigquery
- python312Packages.harlequin-bigquery.dist
- python312Packages.ibis-framework
- python312Packages.ibis-framework.dist
- python312Packages.igraph
- python312Packages.igraph.dist
- python312Packages.iplotx
- python312Packages.iplotx.dist
- python312Packages.itables
- python312Packages.itables.dist
- python312Packages.jupysql
- python312Packages.jupysql.dist
- python312Packages.k-diffusion
- python312Packages.k-diffusion.dist
- python312Packages.kbcstorage
- python312Packages.kbcstorage.dist
- python312Packages.kmapper
- python312Packages.kmapper.dist
- python312Packages.kombu
- python312Packages.kombu.dist
- python312Packages.lancedb
- python312Packages.lancedb.dist
- python312Packages.langchain-community
- python312Packages.langchain-community.dist
- python312Packages.langchain-experimental
- python312Packages.langchain-experimental.dist
- python312Packages.leidenalg
- python312Packages.leidenalg.dist
- python312Packages.librosa
- python312Packages.librosa.dist
- python312Packages.livelossplot
- python312Packages.livelossplot.dist
- python312Packages.llama-cloud-services
- python312Packages.llama-cloud-services.dist
- python312Packages.llama-index
- python312Packages.llama-index-agent-openai
- python312Packages.llama-index-agent-openai.dist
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
- python312Packages.llama-index-program-openai
- python312Packages.llama-index-program-openai.dist
- python312Packages.llama-index-question-gen-openai
- python312Packages.llama-index-question-gen-openai.dist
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
- python312Packages.llama-index-vector-stores-postgres
- python312Packages.llama-index-vector-stores-postgres.dist
- python312Packages.llama-index-vector-stores-qdrant
- python312Packages.llama-index-vector-stores-qdrant.dist
- python312Packages.llama-index.dist
- python312Packages.llama-parse
- python312Packages.llama-parse.dist
- python312Packages.marimo
- python312Packages.marimo.dist
- python312Packages.minari
- python312Packages.minari.dist
- python312Packages.msticpy
- python312Packages.msticpy.dist
- python312Packages.nameko
- python312Packages.nameko.dist
- python312Packages.narwhals
- python312Packages.narwhals.dist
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
- python312Packages.opentelemetry-instrumentation-celery
- python312Packages.opentelemetry-instrumentation-celery.dist
- python312Packages.optuna
- python312Packages.optuna-dashboard
- python312Packages.optuna-dashboard.dist
- python312Packages.optuna.dist
- python312Packages.pandera
- python312Packages.pandera.dist
- python312Packages.panel
- python312Packages.panel.dist
- python312Packages.papermill
- python312Packages.papermill.dist
- python312Packages.piano-transcription-inference
- python312Packages.piano-transcription-inference.dist
- python312Packages.pins
- python312Packages.pins.dist
- python312Packages.plotly
- python312Packages.plotly.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pyannote-pipeline
- python312Packages.pyannote-pipeline.dist
- python312Packages.pylance
- python312Packages.pylance.dist
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.reflex
- python312Packages.reflex-chakra
- python312Packages.reflex-chakra.dist
- python312Packages.reflex.dist
- python312Packages.resampy
- python312Packages.resampy.dist
- python312Packages.scikit-tda
- python312Packages.scikit-tda.dist
- python312Packages.securesystemslib
- python312Packages.securesystemslib.dist
- python312Packages.shiny
- python312Packages.shiny.dist
- python312Packages.sigstore
- python312Packages.sigstore.dist
- python312Packages.skops
- python312Packages.skops.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.smart-open
- python312Packages.smart-open.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python312Packages.snakemake
- python312Packages.snakemake-storage-plugin-s3
- python312Packages.snakemake-storage-plugin-s3.dist
- python312Packages.snakemake-storage-plugin-xrootd
- python312Packages.snakemake-storage-plugin-xrootd.dist
- python312Packages.snakemake.dist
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
- python312Packages.sqlglot
- python312Packages.sqlglot.dist
- python312Packages.streamlit
- python312Packages.streamlit.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- python312Packages.svgdigitizer
- python312Packages.svgdigitizer.dist
- python312Packages.synergy
- python312Packages.synergy.dist
- python312Packages.tenant-schemas-celery
- python312Packages.tenant-schemas-celery.dist
- python312Packages.textacy
- python312Packages.textacy.dist
- python312Packages.textnets
- python312Packages.textnets.dist
- python312Packages.torch-audiomentations
- python312Packages.torch-audiomentations.dist
- python312Packages.torchcrepe
- python312Packages.torchcrepe.dist
- python312Packages.torchlibrosa
- python312Packages.torchlibrosa.dist
- python312Packages.tuf
- python312Packages.tuf.dist
- python312Packages.vector
- python312Packages.vector.dist
- python312Packages.vega
- python312Packages.vega.dist
- python312Packages.wacz
- python312Packages.wacz.dist
- python312Packages.wandb
- python312Packages.wandb.dist
- python312Packages.weasel
- python312Packages.weasel.dist
- python312Packages.whisperx
- python312Packages.whisperx.dist
- python313Packages.altair
- python313Packages.altair.dist
- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python313Packages.backtesting
- python313Packages.backtesting.dist
- python313Packages.bash-kernel
- python313Packages.bash-kernel.dist
- python313Packages.bokeh
- python313Packages.bokeh.dist
- python313Packages.chart-studio
- python313Packages.chart-studio.dist
- python313Packages.cloudpathlib
- python313Packages.cloudpathlib.dist
- python313Packages.coffea
- python313Packages.coffea.dist
- python313Packages.coiled
- python313Packages.coiled.dist
- python313Packages.confluent-kafka
- python313Packages.confluent-kafka.dist
- python313Packages.dash
- python313Packages.dash-bootstrap-components
- python313Packages.dash-bootstrap-components.dist
- python313Packages.dash-bootstrap-templates
- python313Packages.dash-bootstrap-templates.dist
- python313Packages.dash.dist
- python313Packages.dbt-bigquery
- python313Packages.dbt-bigquery.dist
- python313Packages.dissect
- python313Packages.dissect-cobaltstrike
- python313Packages.dissect-cobaltstrike.dist
- python313Packages.dissect-target
- python313Packages.dissect-target.dist
- python313Packages.dissect.dist
- python313Packages.django-storages
- python313Packages.django-storages.dist
- python313Packages.duckdb
- python313Packages.duckdb-engine
- python313Packages.duckdb-engine.dist
- python313Packages.duckdb.dist
- python313Packages.dvc-gs
- python313Packages.dvc-gs.dist
- python313Packages.experiment-utilities
- python313Packages.experiment-utilities.dist
- python313Packages.explorerscript
- python313Packages.explorerscript.dist
- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.fastjet
- python313Packages.fastjet.dist
- python313Packages.filedepot
- python313Packages.filedepot.dist
- python313Packages.firebase-admin
- python313Packages.firebase-admin.dist
- python313Packages.flow-record
- python313Packages.flow-record.dist
- python313Packages.formulaic
- python313Packages.formulaic.dist
- python313Packages.frictionless
- python313Packages.frictionless.dist
- python313Packages.gcp-storage-emulator
- python313Packages.gcp-storage-emulator.dist
- python313Packages.gcsfs
- python313Packages.gcsfs.dist
- python313Packages.google-cloud-automl
- python313Packages.google-cloud-automl.dist
- python313Packages.google-cloud-bigquery
- python313Packages.google-cloud-bigquery.dist
- python313Packages.google-cloud-kms
- python313Packages.google-cloud-kms.dist
- python313Packages.google-cloud-storage
- python313Packages.google-cloud-storage.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.harlequin-bigquery
- python313Packages.harlequin-bigquery.dist
- python313Packages.holoviews
- python313Packages.holoviews.dist
- python313Packages.hvplot
- python313Packages.hvplot.dist
- python313Packages.ibis-framework
- python313Packages.ibis-framework.dist
- python313Packages.igraph
- python313Packages.igraph.dist
- python313Packages.intake
- python313Packages.intake.dist
- python313Packages.iplotx
- python313Packages.iplotx.dist
- python313Packages.itables
- python313Packages.itables.dist
- python313Packages.jupysql
- python313Packages.jupysql.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.kbcstorage
- python313Packages.kbcstorage.dist
- python313Packages.kmapper
- python313Packages.kmapper.dist
- python313Packages.kombu
- python313Packages.kombu.dist
- python313Packages.lancedb
- python313Packages.lancedb.dist
- python313Packages.langchain-community
- python313Packages.langchain-community.dist
- python313Packages.langchain-experimental
- python313Packages.langchain-experimental.dist
- python313Packages.leidenalg
- python313Packages.leidenalg.dist
- python313Packages.librosa
- python313Packages.librosa.dist
- python313Packages.livelossplot
- python313Packages.livelossplot.dist
- python313Packages.llama-cloud-services
- python313Packages.llama-cloud-services.dist
- python313Packages.llama-index
- python313Packages.llama-index-agent-openai
- python313Packages.llama-index-agent-openai.dist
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
- python313Packages.llama-index-program-openai
- python313Packages.llama-index-program-openai.dist
- python313Packages.llama-index-question-gen-openai
- python313Packages.llama-index-question-gen-openai.dist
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
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-postgres.dist
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-index-vector-stores-qdrant.dist
- python313Packages.llama-index.dist
- python313Packages.llama-parse
- python313Packages.llama-parse.dist
- python313Packages.msticpy
- python313Packages.msticpy.dist
- python313Packages.nameko
- python313Packages.nameko.dist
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
- python313Packages.optuna
- python313Packages.optuna-dashboard
- python313Packages.optuna-dashboard.dist
- python313Packages.optuna.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.panel
- python313Packages.panel.dist
- python313Packages.papermill
- python313Packages.papermill.dist
- python313Packages.piano-transcription-inference
- python313Packages.piano-transcription-inference.dist
- python313Packages.pins
- python313Packages.pins.dist
- python313Packages.plotly
- python313Packages.plotly.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
- python313Packages.pylance
- python313Packages.pylance.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python313Packages.resampy
- python313Packages.resampy.dist
- python313Packages.scikit-tda
- python313Packages.scikit-tda.dist
- python313Packages.securesystemslib
- python313Packages.securesystemslib.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- python313Packages.sigstore
- python313Packages.sigstore.dist
- python313Packages.skops
- python313Packages.skops.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- python313Packages.smart-open
- python313Packages.smart-open.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- snakemake (python313Packages.snakemake)
- python313Packages.snakemake-storage-plugin-s3
- python313Packages.snakemake-storage-plugin-s3.dist
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.snakemake-storage-plugin-xrootd.dist
- snakemake.dist (python313Packages.snakemake.dist)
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
- python313Packages.sqlglot
- python313Packages.sqlglot.dist
- streamlit (python313Packages.streamlit)
- streamlit.dist (python313Packages.streamlit.dist)
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist
- python313Packages.synergy
- python313Packages.synergy.dist
- python313Packages.textacy
- python313Packages.textacy.dist
- python313Packages.torch-audiomentations
- python313Packages.torch-audiomentations.dist
- python313Packages.torchcrepe
- python313Packages.torchcrepe.dist
- python313Packages.torchlibrosa
- python313Packages.torchlibrosa.dist
- python313Packages.tuf
- python313Packages.tuf.dist
- python313Packages.vector
- python313Packages.vector.dist
- python313Packages.vega
- python313Packages.vega.dist
- python313Packages.wandb
- python313Packages.wandb.dist
- python313Packages.weasel
- python313Packages.weasel.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- quark-engine
- quark-engine.dist
- tandoor-recipes
- theharvester
- theharvester.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

---

Error logs: `aarch64-darwin`

python312Packages.holoviews
<pre>                self.validate(hinted_value)
        except ValueError as e:
            for tp, converter in self.alternatives:
                if tp.is_valid(value):
                    value = converter(value)
                    break
            else:
                error = e

        if error is None:
            value = self.transform(value)
        else:
            obj_repr = owner if isinstance(owner, HasProps) else owner.__name__
>           raise ValueError(f"failed to validate {obj_repr}.{name}: {error}")
E           ValueError: failed to validate PolyDrawTool(id='p13635', ...).renderers: expected an element of List(TypeOfAttr(Instance(GlyphRenderer), 'glyph', Either(Instance(MultiLine), Instance(Patches)))), got seq with invalid items [GlyphRenderer(id='p13631', ...)]

/nix/store/vzdfpi1gvv9yy10qjk0plwyg0bgyr9wa-python3.12-bokeh-3.7.3/lib/python3.12/site-packages/bokeh/core/property/bases.py:363: ValueError
=========================== short test summary info ============================
FAILED holoviews/tests/plotting/bokeh/test_elementplot.py::TestElementPlot::test_categorical_axis_fontsize_both - ValueError: failed to validate PolyDrawTool(id='p13635', ...).renderers: ex...
= 1 failed, 3353 passed, 585 skipped, 243 deselected, 2 xfailed in 322.81s (0:05:22) =</pre>

python312Packages.lifelines
<pre>
lifelines/tests/utils/test_utils.py::test_qth_survival_time_accepts_a_model
  /private/tmp/nix-build-python3.12-lifelines-0.30.0.drv-0/source/lifelines/fitters/__init__.py:279: ApproximationWarning: Approximating using `survival_function_`. To increase accuracy, try using or increasing the resolution of the timeline kwarg in `.fit(..., timeline=timeline)`.

    warnings.warn(

lifelines/tests/utils/test_utils.py::test_rmst_works_with_return_variance
  /private/tmp/nix-build-python3.12-lifelines-0.30.0.drv-0/source/lifelines/utils/__init__.py:263: ApproximationWarning: Approximating RMST using the precomputed survival function. You likely will get a more accurate estimate if you provide the fitted Model instead of the survival function.

    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
===Flaky Test Report===

test_rmst_approximate_solution passed 1 out of the required 1 times. Success!

===End Flaky Test Report===
=========================== short test summary info ============================
FAILED lifelines/tests/test_npmle.py::test_mice_scipy - AssertionError:
==== 1 failed, 143 passed, 75 skipped, 1 deselected, 58 warnings in 52.20s =====</pre>

python313Packages.celery
<pre>          call_errbacks=call_errbacks,
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
      )
      ^
    File "/nix/store/v72ywdz0dd2d6sb3knymx9ww8r6pcqba-python3-3.13.5/lib/python3.13/unittest/mock.py", line 1169, in __call__
      return self._mock_call(*args, **kwargs)
             ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
    File "/nix/store/v72ywdz0dd2d6sb3knymx9ww8r6pcqba-python3-3.13.5/lib/python3.13/unittest/mock.py", line 1173, in _mock_call
      return self._execute_mock_call(*args, **kwargs)
             ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
    File "/nix/store/v72ywdz0dd2d6sb3knymx9ww8r6pcqba-python3-3.13.5/lib/python3.13/unittest/mock.py", line 1228, in _execute_mock_call
      raise effect
  Exception

    warn(RuntimeWarning(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED t/unit/utils/test_platforms.py::test_check_privileges_without_c_force_root_and_no_group_entry[accept_content2] - AssertionError: assert 'unclosed fil...ndom name=15>' == 'An entry for...ri...
= 1 failed, 2965 passed, 27 skipped, 3 xfailed, 115 warnings, 8448 subtests passed in 64.83s (0:01:04) =</pre>

python313Packages.compressai
<pre>    rc = osapipe.close()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <os._wrap_close object at 0x363901d30>

>   ???
E   BrokenPipeError: [Errno 32] Broken pipe

<frozen os>:1043: BrokenPipeError
----------------------------- Captured stderr call -----------------------------
/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/sh: line 1: osascript: command not found
=============================== warnings summary ===============================
../../../../nix/store/d0qllfvfckrgc144x7dnbh82c0mg55dy-python3.13-compressai-1.2.6/lib/python3.13/site-packages/compressai/models/video/google.py:353
  /nix/store/d0qllfvfckrgc144x7dnbh82c0mg55dy-python3.13-compressai-1.2.6/lib/python3.13/site-packages/compressai/models/video/google.py:353: FutureWarning: `torch.cuda.amp.autocast(args...)` is deprecated. Please use `torch.amp.autocast('cuda', args...)` instead.
    @amp.autocast(enabled=False)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_plot.py::test_plot[plotly-psnr] - BrokenPipeError: [Errno 32] Broken pipe
===== 1 failed, 136 passed, 4 skipped, 46 deselected, 1 warning in 13.98s ======</pre>

python313Packages.lifelines
<pre>
lifelines/tests/utils/test_utils.py::test_qth_survival_time_accepts_a_model
  /private/tmp/nix-build-python3.13-lifelines-0.30.0.drv-0/source/lifelines/fitters/__init__.py:279: ApproximationWarning: Approximating using `survival_function_`. To increase accuracy, try using or increasing the resolution of the timeline kwarg in `.fit(..., timeline=timeline)`.

    warnings.warn(

lifelines/tests/utils/test_utils.py::test_rmst_works_with_return_variance
  /private/tmp/nix-build-python3.13-lifelines-0.30.0.drv-0/source/lifelines/utils/__init__.py:263: ApproximationWarning: Approximating RMST using the precomputed survival function. You likely will get a more accurate estimate if you provide the fitted Model instead of the survival function.

    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
===Flaky Test Report===

test_rmst_approximate_solution passed 1 out of the required 1 times. Success!

===End Flaky Test Report===
=========================== short test summary info ============================
FAILED lifelines/tests/test_npmle.py::test_mice_scipy - AssertionError:
= 1 failed, 143 passed, 75 skipped, 1 deselected, 61 warnings in 150.14s (0:02:30) =</pre>
