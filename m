From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.polars: fix the mimalloc flag
Date: Fri, 06 Feb 2026 14:02:02 +0000
Message-ID: <486282.c3860656086@nixpkgs.nixlore.dev>
In-Reply-To: <486282@nixpkgs.nixlore.dev>
References: <486282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486282#issuecomment-3860656086
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 486282`
Commit: `34a348a0590f88fece4c5a1773fbbc7b94c70445`

---
### `x86_64-linux`

  :fast_forward: 10 packages marked as broken and skipped:

- azure-cli-extensions.confcom
- azure-cli-extensions.confcom.dist
- picosnitch
- picosnitch.dist
- python313Packages.spyder
- python313Packages.spyder.dist
- python314Packages.spyder
- python314Packages.spyder.dist
- spyder
- spyder.dist

  :x: 61 packages failed to build:

- napalm
- napalm.dist
- peering-manager
- python313Packages.arviz-plots
- python313Packages.arviz-plots.dist
- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python313Packages.bambi
- python313Packages.bambi.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.napalm
- python313Packages.napalm-hp-procurve
- python313Packages.napalm-hp-procurve.dist
- python313Packages.napalm-ros
- python313Packages.napalm-ros.dist
- python313Packages.napalm.dist
- python313Packages.netbox-napalm-plugin
- python313Packages.netbox-napalm-plugin.dist
- python313Packages.pytest-ansible
- python313Packages.pytest-ansible.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python313Packages.rerun-sdk
- python313Packages.rerun-sdk.dist
- python314Packages.arviz-plots
- python314Packages.arviz-plots.dist
- python314Packages.dbt-adapters
- python314Packages.dbt-adapters.dist
- python314Packages.dbt-bigquery
- python314Packages.dbt-bigquery.dist
- python314Packages.dbt-common
- python314Packages.dbt-common.dist
- python314Packages.dbt-core
- python314Packages.dbt-core.dist
- python314Packages.dbt-postgres
- python314Packages.dbt-postgres.dist
- python314Packages.dbt-redshift
- python314Packages.dbt-redshift.dist
- python314Packages.dbt-snowflake
- python314Packages.dbt-snowflake.dist
- python314Packages.jupysql
- python314Packages.jupysql.dist
- python314Packages.napalm
- python314Packages.napalm-hp-procurve
- python314Packages.napalm-hp-procurve.dist
- python314Packages.napalm-ros
- python314Packages.napalm-ros.dist
- python314Packages.napalm.dist
- python314Packages.pyatv
- python314Packages.pyatv.dist
- python314Packages.pytest-ansible
- python314Packages.pytest-ansible.dist
- python314Packages.reflex
- python314Packages.reflex-chakra
- python314Packages.reflex-chakra.dist
- python314Packages.reflex.dist
- python314Packages.spyder-kernels
- python314Packages.spyder-kernels.dist

  :white_check_mark: 670 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- alpaca
- ansible (python313Packages.ansible-core)
- ansible-doctor
- ansible-doctor.dist
- ansible-lint
- ansible-lint.dist
- ansible-navigator
- ansible-navigator.dist
- ansible.dist (python313Packages.ansible-core.dist)
- apache-airflow
- apache-airflow.dist
- apkleaks
- apkleaks.dist
- appdaemon
- appdaemon.dist
- bbot
- bbot.dist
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
- dbt (python313Packages.dbt-core)
- dbt.dist (python313Packages.dbt-core.dist)
- deepdiff (python313Packages.deepdiff)
- deepdiff.dist (python313Packages.deepdiff.dist)
- deeptools
- deeptools.dist
- flattenReferencesGraph
- flattenReferencesGraph.dist
- harlequin
- harlequin.dist
- hp2p
- immich-machine-learning
- immich-machine-learning.dist
- jadx
- litellm
- litellm.dist
- marimo (python313Packages.marimo)
- marimo.dist (python313Packages.marimo.dist)
- meshtastic
- meshtastic.dist
- molecule (python313Packages.molecule)
- molecule.dist (python313Packages.molecule.dist)
- multiqc
- multiqc.dist
- newelle
- open-webui
- open-webui.dist
- poetry
- poetry.dist
- poetryPlugins.poetry-audit-plugin
- poetryPlugins.poetry-audit-plugin.dist
- poetryPlugins.poetry-plugin-export
- poetryPlugins.poetry-plugin-export.dist
- poetryPlugins.poetry-plugin-shell
- poetryPlugins.poetry-plugin-shell.dist
- poetryPlugins.poetry-plugin-up
- poetryPlugins.poetry-plugin-up.dist
- prowler
- prowler.dist
- pyinfra (python313Packages.pyinfra)
- pyinfra.dist (python313Packages.pyinfra.dist)
- python313Packages.albumentations
- python313Packages.albumentations.dist
- python313Packages.altair
- python313Packages.altair.dist
- python313Packages.ansible
- python313Packages.ansible-compat
- python313Packages.ansible-compat.dist
- python313Packages.ansible-kernel
- python313Packages.ansible-kernel.dist
- python313Packages.ansible-runner
- python313Packages.ansible-runner.dist
- python313Packages.ansible-vault-rw
- python313Packages.ansible-vault-rw.dist
- python313Packages.ansible.dist
- python313Packages.arviz
- python313Packages.arviz.dist
- python313Packages.backtesting
- python313Packages.backtesting.dist
- python313Packages.biocframe
- python313Packages.biocframe.dist
- python313Packages.bokeh
- python313Packages.bokeh.dist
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
- python313Packages.coinmetrics-api-client
- python313Packages.coinmetrics-api-client.dist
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
- python313Packages.dbt-adapters
- python313Packages.dbt-adapters.dist
- python313Packages.dbt-bigquery
- python313Packages.dbt-bigquery.dist
- python313Packages.dbt-common
- python313Packages.dbt-common.dist
- python313Packages.dbt-postgres
- python313Packages.dbt-postgres.dist
- python313Packages.dbt-redshift
- python313Packages.dbt-redshift.dist
- python313Packages.dbt-snowflake
- python313Packages.dbt-snowflake.dist
- python313Packages.deltalake
- python313Packages.deltalake.dist
- python313Packages.dipy
- python313Packages.dipy.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.dynaconf
- python313Packages.dynaconf.dist
- python313Packages.energyflow
- python313Packages.energyflow.dist
- python313Packages.executorch
- python313Packages.executorch.dist
- python313Packages.experiment-utilities
- python313Packages.experiment-utilities.dist
- python313Packages.explorerscript
- python313Packages.explorerscript.dist
- python313Packages.extra-streamlit-components
- python313Packages.extra-streamlit-components.dist
- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.fastexcel
- python313Packages.fastexcel.dist
- python313Packages.formulaic
- python313Packages.formulaic.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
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
- python313Packages.insightface
- python313Packages.insightface.dist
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
- python313Packages.kagglehub
- python313Packages.kagglehub.dist
- python313Packages.kmapper
- python313Packages.kmapper.dist
- python313Packages.kokoro
- python313Packages.kokoro.dist
- python313Packages.lancedb
- python313Packages.lancedb.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.leidenalg
- python313Packages.leidenalg.dist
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
- python313Packages.meshtastic
- python313Packages.meshtastic.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.msticpy
- python313Packages.msticpy.dist
- python313Packages.narwhals
- python313Packages.narwhals.dist
- python313Packages.nbsmoke
- python313Packages.nbsmoke.dist
- python313Packages.neurokit2
- python313Packages.neurokit2.dist
- python313Packages.niaarm
- python313Packages.niaarm.dist
- python313Packages.nipype
- python313Packages.nipype.dist
- python313Packages.niworkflows
- python313Packages.niworkflows.dist
- python313Packages.nutpie
- python313Packages.nutpie.dist
- python313Packages.optuna
- python313Packages.optuna-dashboard
- python313Packages.optuna-dashboard.dist
- python313Packages.optuna.dist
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
- python313Packages.plopp
- python313Packages.plopp.dist
- python313Packages.plotly
- python313Packages.plotly.dist
- python313Packages.polars
- python313Packages.polars.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
- python313Packages.pyatv
- python313Packages.pyatv.dist
- python313Packages.pybids
- python313Packages.pybids.dist
- python313Packages.pylance
- python313Packages.pylance.dist
- python313Packages.pylitterbot
- python313Packages.pylitterbot.dist
- python313Packages.pymc
- python313Packages.pymc.dist
- python313Packages.pymoo
- python313Packages.pymoo.dist
- python313Packages.pyreadstat
- python313Packages.pyreadstat.dist
- python313Packages.pytest-shared-session-scope
- python313Packages.pytest-shared-session-scope.dist
- python313Packages.pytest-testinfra
- python313Packages.pytest-testinfra.dist
- python313Packages.qcodes
- python313Packages.qcodes-contrib-drivers
- python313Packages.qcodes-contrib-drivers.dist
- python313Packages.qcodes.dist
- python313Packages.rds2py
- python313Packages.rds2py.dist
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
- python313Packages.skytemple-dtef
- python313Packages.skytemple-dtef.dist
- python313Packages.skytemple-files
- python313Packages.skytemple-files.dist
- python313Packages.skytemple-ssb-debugger
- python313Packages.skytemple-ssb-debugger.dist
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
- python313Packages.spyder-kernels
- python313Packages.spyder-kernels.dist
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
- python313Packages.swh-export
- python313Packages.swh-export.dist
- python313Packages.swh-scheduler
- python313Packages.swh-scheduler.dist
- python313Packages.swh-storage
- python313Packages.swh-storage.dist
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
- python313Packages.textual-fastdatatable
- python313Packages.textual-fastdatatable.dist
- python313Packages.tianshou
- python313Packages.tianshou.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python313Packages.trx-python
- python313Packages.trx-python.dist
- ttp (python313Packages.ttp)
- ttp.dist (python313Packages.ttp.dist)
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.ultralytics
- python313Packages.ultralytics.dist
- python313Packages.unstructured
- python313Packages.unstructured-client
- python313Packages.unstructured-client.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python313Packages.unstructured.dist
- python313Packages.vega
- python313Packages.vega.dist
- python313Packages.wandb
- python313Packages.wandb.dist
- python313Packages.weaviate-client
- python313Packages.weaviate-client.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python314Packages.albumentations
- python314Packages.albumentations.dist
- python314Packages.altair
- python314Packages.altair.dist
- python314Packages.ansible
- python314Packages.ansible-compat
- python314Packages.ansible-compat.dist
- python314Packages.ansible-core
- python314Packages.ansible-core.dist
- python314Packages.ansible-kernel
- python314Packages.ansible-kernel.dist
- python314Packages.ansible-runner
- python314Packages.ansible-runner.dist
- python314Packages.ansible-vault-rw
- python314Packages.ansible-vault-rw.dist
- python314Packages.ansible.dist
- python314Packages.backtesting
- python314Packages.backtesting.dist
- python314Packages.biocframe
- python314Packages.biocframe.dist
- python314Packages.bokeh
- python314Packages.bokeh.dist
- python314Packages.bumps
- python314Packages.bumps.dist
- python314Packages.chart-studio
- python314Packages.chart-studio.dist
- python314Packages.coiled
- python314Packages.coiled.dist
- python314Packages.coinmetrics-api-client
- python314Packages.coinmetrics-api-client.dist
- python314Packages.compressai
- python314Packages.compressai.dist
- python314Packages.dash
- python314Packages.dash-bootstrap-components
- python314Packages.dash-bootstrap-components.dist
- python314Packages.dash-bootstrap-templates
- python314Packages.dash-bootstrap-templates.dist
- python314Packages.dash.dist
- python314Packages.deepdiff
- python314Packages.deepdiff.dist
- python314Packages.deltalake
- python314Packages.deltalake.dist
- python314Packages.dipy
- python314Packages.dipy.dist
- python314Packages.dynaconf
- python314Packages.dynaconf.dist
- python314Packages.experiment-utilities
- python314Packages.experiment-utilities.dist
- python314Packages.explorerscript
- python314Packages.explorerscript.dist
- python314Packages.extra-streamlit-components
- python314Packages.extra-streamlit-components.dist
- python314Packages.fastexcel
- python314Packages.fastexcel.dist
- python314Packages.formulaic
- python314Packages.formulaic.dist
- python314Packages.gradio
- python314Packages.gradio.dist
- python314Packages.great-tables
- python314Packages.great-tables.dist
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
- python314Packages.insightface
- python314Packages.insightface.dist
- python314Packages.intake
- python314Packages.intake.dist
- python314Packages.iplotx
- python314Packages.iplotx.dist
- python314Packages.itables
- python314Packages.itables.dist
- python314Packages.k-diffusion
- python314Packages.k-diffusion.dist
- python314Packages.kagglehub
- python314Packages.kagglehub.dist
- python314Packages.kmapper
- python314Packages.kmapper.dist
- python314Packages.lancedb
- python314Packages.lancedb.dist
- python314Packages.layoutparser
- python314Packages.layoutparser.dist
- python314Packages.leidenalg
- python314Packages.leidenalg.dist
- python314Packages.lida
- python314Packages.lida.dist
- python314Packages.lifelines
- python314Packages.lifelines.dist
- python314Packages.linearmodels
- python314Packages.linearmodels.dist
- python314Packages.livelossplot
- python314Packages.livelossplot.dist
- python314Packages.marimo
- python314Packages.marimo.dist
- python314Packages.meshtastic
- python314Packages.meshtastic.dist
- python314Packages.mlcroissant
- python314Packages.mlcroissant.dist
- python314Packages.molecule
- python314Packages.molecule.dist
- python314Packages.msticpy
- python314Packages.msticpy.dist
- python314Packages.narwhals
- python314Packages.narwhals.dist
- python314Packages.nbsmoke
- python314Packages.nbsmoke.dist
- python314Packages.neurokit2
- python314Packages.neurokit2.dist
- python314Packages.niaarm
- python314Packages.niaarm.dist
- python314Packages.nipype
- python314Packages.nipype.dist
- python314Packages.niworkflows
- python314Packages.niworkflows.dist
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
- python314Packages.plopp
- python314Packages.plopp.dist
- python314Packages.plotly
- python314Packages.plotly.dist
- python314Packages.polars
- python314Packages.polars.dist
- python314Packages.pybids
- python314Packages.pybids.dist
- python314Packages.pyinfra
- python314Packages.pyinfra.dist
- python314Packages.pylance
- python314Packages.pylance.dist
- python314Packages.pyreadstat
- python314Packages.pyreadstat.dist
- python314Packages.pytest-shared-session-scope
- python314Packages.pytest-shared-session-scope.dist
- python314Packages.pytest-testinfra
- python314Packages.pytest-testinfra.dist
- python314Packages.qcodes
- python314Packages.qcodes-contrib-drivers
- python314Packages.qcodes-contrib-drivers.dist
- python314Packages.qcodes.dist
- python314Packages.rds2py
- python314Packages.rds2py.dist
- python314Packages.rerun-sdk
- python314Packages.rerun-sdk.dist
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
- python314Packages.textual-fastdatatable
- python314Packages.textual-fastdatatable.dist
- python314Packages.trx-python
- python314Packages.trx-python.dist
- python314Packages.ttp
- python314Packages.ttp.dist
- python314Packages.txtai
- python314Packages.txtai.dist
- python314Packages.ultralytics
- python314Packages.ultralytics.dist
- python314Packages.unstructured
- python314Packages.unstructured-client
- python314Packages.unstructured-client.dist
- python314Packages.unstructured-inference
- python314Packages.unstructured-inference.dist
- python314Packages.unstructured.dist
- python314Packages.vega
- python314Packages.vega.dist
- python314Packages.wandb
- python314Packages.wandb.dist
- python314Packages.weaviate-client
- python314Packages.weaviate-client.dist
- quark-engine
- quark-engine.dist
- rembg
- rembg.dist
- sasview
- sasview.dist
- scap-security-guide
- skytemple
- skytemple.dist
- sptk
- sqlit-tui
- sqlit-tui.dist
- swh
- tests.home-assistant-component-tests.apple_tv
- tests.home-assistant-component-tests.litterrobot
- theharvester
- theharvester.dist
- tocpdf
- tocpdf.dist
- tts
- tts.dist
- unstructured-api
- whisper-ctranslate2
- whisper-ctranslate2.dist

---

Error logs: `x86_64-linux`

python313Packages.arviz-plots
<pre>    |     raise DeadlineExceeded(
    |         datetime.timedelta(seconds=runtime), self.settings.deadline
    |     )
    | hypothesis.errors.DeadlineExceeded: Test took 8285.87ms, which exceeds the deadline of 3000.00ms. If you expect test cases to take this long, you can use @settings(deadline=...) to either set a higher deadline, or to disable it with deadline=None.
    +------------------------------------
============================= slowest 10 durations =============================
42.10s call     tests/test_hypothesis_plots.py::test_plot_dgof_dist
31.92s call     tests/test_hypothesis_plots.py::test_plot_trace_dist
30.64s call     tests/test_hypothesis_plots.py::test_plot_rank_dist
24.99s call     tests/test_plots.py::TestPlots::test_plot_dgof_dist[kde-bokeh]
23.09s call     tests/test_hypothesis_plots.py::test_plot_pair
18.13s call     tests/test_hypothesis_plots.py::test_plot_rank
16.96s call     tests/test_hypothesis_plots.py::test_plot_psense
15.69s call     tests/test_hypothesis_plots.py::test_plot_dgof
11.33s call     tests/test_hypothesis_plots.py::test_plot_ecdf_pit
10.02s call     tests/test_hypothesis_plots.py::test_plot_psense_quantities
=========================== short test summary info ============================
FAILED tests/test_hypothesis_plots.py::test_plot_dgof_dist - DeadlineExceeded(&#x27;Test took 4047.87ms, which exceeds the deadline of 3000.00ms. If you expect test cases to take this long, you can use @settings(deadline=...) to either set a higher deadline, or to disable it with deadline=None.&#x27;) [single exception in FlakyFailure]
FAILED tests/test_hypothesis_plots.py::test_plot_rank_dist - DeadlineExceeded(&#x27;Test took 8285.87ms, which exceeds the deadline of 3000.00ms. If you expect test cases to take this long, you can use @settings(deadline=...) to either set a higher deadline, or to disable it with deadline=None.&#x27;) [single exception in FlakyFailure]
============= 2 failed, 610 passed, 4 skipped in 641.99s (0:10:41) =============</pre>

python313Packages.ax-platform
<pre>
ax/utils/stats/tests/test_math_utils.py::RelativizeTest::test_relativize_with_covariance
  /build/source/ax/utils/stats/math_utils.py:115: RuntimeWarning:

  invalid value encountered in sqrt

ax/utils/testing/tests/test_mock.py::TestMock::test_optimize_with_nsgaii_mocks
  /nix/store/dw98b43j016jwwfrv8839h0rv48r1sh7-python3.13-botorch-0.16.1/lib/python3.13/site-packages/botorch/acquisition/analytic.py:340: NumericsWarning:

  ExpectedImprovement has known numerical issues that lead to suboptimal optimization performance. It is strongly recommended to simply replace

  	 ExpectedImprovement 	 --&gt; 	 LogExpectedImprovement

  instead, which fixes the issues and has the same API. See https://arxiv.org/abs/2310.20708 for details.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED ax/adapter/tests/test_registry.py::ModelRegistryTest::test_SAAS_MTGP - TimeoutError: Test took longer than 120 seconds. To see a profiler output, set `TestCase.PROFILE_TESTS` to `True`. To specify a reason for a long running test, utilize the @ax_long_test decorator. If your test is long because it&#x27;s doing modeling, please use the @mock_botorch_optimize decorator and see if that helps.
FAILED ax/adapter/tests/test_torch_adapter.py::TorchAdapterTest::test_fitting_auxiliary_experiment_dataset - TimeoutError: Test took longer than 120 seconds. To see a profiler output, set `TestCase.PROFILE_TESTS` to `True`. To specify a reason for a long running test, utilize the @ax_long_test decorator. If your test is long because it&#x27;s doing modeling, please use the @mock_botorch_optimize decorator and see if that helps.
== 2 failed, 1518 passed, 110 deselected, 3700 warnings in 2180.49s (0:36:20) ==</pre>

python313Packages.pytest-ansible
<pre>6.36s call     tests/test_adhoc_result.py::test_not_contains[True-glob]
6.34s call     tests/test_fixtures.py::test_ansible_facts
6.30s call     tests/test_adhoc_result.py::test_getitem[True-another_host]
6.29s call     tests/test_adhoc_result.py::test_not_getattr[True-glob]
6.28s call     tests/test_adhoc_result.py::test_not_contains[True-none]
6.23s call     tests/test_adhoc_result.py::test_contains[True-another_host]
6.13s call     tests/test_adhoc_result.py::test_len[True]
=========================== short test summary info ============================
SKIPPED [2] tests/test_module_result.py:94: condition: True
SKIPPED [1] tests/test_plugin.py:62: Functionality is unsupported on Ansible 2.19+
SKIPPED [1] tests/test_plugin.py:86: Functionality is unsupported on Ansible 2.19+
FAILED tests/test_fixtures.py::test_ansible_module - assert &lt;ExitCode.TESTS_FAILED: 1&gt; == &lt;ExitCode.OK: 0&gt;
FAILED tests/test_fixtures.py::test_localhost - assert &lt;ExitCode.TESTS_FAILED: 1&gt; == &lt;ExitCode.OK: 0&gt;

Results (47.23s):
     264 passed
       2 failed
         - tests/test_fixtures.py:37 test_ansible_module
         - tests/test_fixtures.py:79 test_localhost
       4 skipped</pre>

python313Packages.reflex
<pre>
tests/units/test_attribute_access_type.py: 10 warnings
  /build/source/reflex/utils/types.py:382: PydanticDeprecatedSince20:

  The `__fields__` attribute is deprecated, use the `model_fields` class property instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/

tests/units/test_attribute_access_type.py: 10 warnings
  /build/source/reflex/utils/types.py:384: PydanticDeprecatedSince20:

  The `__fields__` attribute is deprecated, use the `model_fields` class property instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/

tests/units/test_model.py::test_upcast_event_handler_arg[handler0-payload0]
  /build/source/reflex/state.py:1912: PydanticDeprecatedSince20:

  The `__fields__` attribute is deprecated, use the `model_fields` class property instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/units/test_state.py::test_state_manager_lock_warning_threshold_contend - reflex.utils.exceptions.LockExpiredError: Lock expired for token 36aad192-8...
= 1 failed, 3507 passed, 17 skipped, 31 deselected, 75 warnings in 76.27s (0:01:16) =</pre>

python313Packages.rerun-sdk
<pre>            rec.save(rec_path)

            sz1 = log_and_get_size(rec, rec_path)
            sz2 = log_and_get_size(rec, rec_path)

&gt;           assert sz2 &gt; sz1, &quot;Expected the file size to increase&quot;
E           AssertionError: Expected the file size to increase
E           assert 2591 &gt; 2591

rerun_py/tests/unit/test_batcher_config.py:87: AssertionError
=============================== warnings summary ===============================
rerun_py/tests/unit/test_multiprocessing_gc.py::test_multiprocessing_gc
  /nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=13798) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED rerun_py/tests/unit/test_batcher_config.py::test_flush_always - AssertionError: Expected the file size to increase
assert 2591 &gt; 2591
=========== 1 failed, 549 passed, 6 deselected, 1 warning in 18.64s ============</pre>

python314Packages.arviz-plots
<pre>    │       Data variables:
    │           mu         (ci_bound) float64 16B 0.4389 1.671
    │           theta      (hierarchy, ci_bound) float64 112B -0.07926 1.204 ... 0.7839
    │           tau        (ci_bound) float64 16B 0.4849 2.251
    └── Group: /twig
            Dimensions:    (ci_bound: 2, hierarchy: 7)
            Coordinates:
              * ci_bound   (ci_bound) &lt;U5 40B &#x27;lower&#x27; &#x27;upper&#x27;
              * hierarchy  (hierarchy) int64 56B 0 1 2 3 4 5 6
            Data variables:
                mu         (ci_bound) float64 16B -0.5305 2.531
                theta      (hierarchy, ci_bound) float64 112B -0.9648 2.121 ... -1.505 1.793
                tau        (ci_bound) float64 16B 0.1426 5.474,
    visuals={&#x27;dist&#x27;: True, &#x27;title&#x27;: True, &#x27;ecdf_lines&#x27;: {&#x27;color&#x27;: &#x27;red&#x27;}},
    kind=&#x27;dot&#x27;,
    ci_prob=0.6905673583619638,
)

You can reproduce this example by temporarily adding @reproduce_failure(&#x27;6.145.1&#x27;, b&#x27;AAFBAEECAUEDQQIBQQFBAwBBAig/5hkgt3sxIA==&#x27;) as a decorator on your test case
============= 1 failed, 611 passed, 4 skipped in 568.25s (0:09:28) =============</pre>

python314Packages.dbt-common
<pre>  /nix/store/d05gn48p5rllcpz206n0hpzrnhliij2j-python3.14-pytimeparse-1.1.8/lib/python3.14/site-packages/pytimeparse/__init__.py:19: DeprecationWarning: codecs.open() is deprecated. Use open() instead.
    with open(path.join(path.dirname(__file__), &#x27;VERSION&#x27;),

tests/unit/test_record.py:22: 96 warnings
  /build/source/tests/unit/test_record.py:22: PytestCollectionWarning: cannot collect test class &#x27;TestRecordParams&#x27; because it has a __init__ constructor (from: tests/unit/test_record.py)
    @dataclasses.dataclass

tests/unit/test_record.py:29: 96 warnings
  /build/source/tests/unit/test_record.py:29: PytestCollectionWarning: cannot collect test class &#x27;TestRecordResult&#x27; because it has a __init__ constructor (from: tests/unit/test_record.py)
    @dataclasses.dataclass

tests/unit/test_record.py:34: 96 warnings
  /build/source/tests/unit/test_record.py:34: PytestCollectionWarning: cannot collect test class &#x27;TestRecord&#x27; because it has a __init__ constructor (from: tests/unit/test_record.py)
    @Recorder.register_record_type

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit/test_record.py::test_recorded_function_with_override_and_additional_optional_fields - assert 5 == 6
FAILED tests/unit/test_record.py::test_recorded_function_with_override_and_additional_fields - KeyError: &#x27;TestAutoRecord&#x27;
=========== 2 failed, 238 passed, 1 skipped, 384 warnings in 41.12s ============</pre>

python314Packages.pytest-ansible
<pre>3.26s call     tests/test_adhoc_result.py::test_items[True]
3.25s call     tests/test_adhoc_result.py::test_getattr[True-extra-hosts_extra]
3.25s call     tests/test_adhoc_result.py::test_not_getattr[True-none]
3.16s call     tests/test_adhoc_result.py::test_contains[True-extra-hosts_extra]
3.12s call     tests/test_adhoc_result.py::test_getattr[True-another_host]
3.06s call     tests/test_adhoc_result.py::test_getitem[True-extra-hosts_extra]
3.05s call     tests/test_adhoc_result.py::test_getitem[True-another_host]
=========================== short test summary info ============================
SKIPPED [2] tests/test_module_result.py:94: condition: True
SKIPPED [1] tests/test_plugin.py:62: Functionality is unsupported on Ansible 2.19+
SKIPPED [1] tests/test_plugin.py:86: Functionality is unsupported on Ansible 2.19+
FAILED tests/test_fixtures.py::test_ansible_module - assert &lt;ExitCode.TESTS_FAILED: 1&gt; == &lt;ExitCode.OK: 0&gt;
FAILED tests/test_fixtures.py::test_localhost - assert &lt;ExitCode.TESTS_FAILED: 1&gt; == &lt;ExitCode.OK: 0&gt;

Results (19.60s):
     264 passed
       2 failed
         - tests/test_fixtures.py:37 test_ansible_module
         - tests/test_fixtures.py:79 test_localhost
       4 skipped</pre>

python314Packages.reflex
<pre>tests/units/test_attribute_access_type.py: 10 warnings
  /build/source/reflex/utils/types.py:382: PydanticDeprecatedSince20:

  The `__fields__` attribute is deprecated, use the `model_fields` class property instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/

tests/units/test_attribute_access_type.py: 10 warnings
  /build/source/reflex/utils/types.py:384: PydanticDeprecatedSince20:

  The `__fields__` attribute is deprecated, use the `model_fields` class property instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/

tests/units/test_model.py::test_upcast_event_handler_arg[handler0-payload0]
  /build/source/reflex/state.py:1912: PydanticDeprecatedSince20:

  The `__fields__` attribute is deprecated, use the `model_fields` class property instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/units/test_state.py::test_state_manager_lock_expire_contend - reflex.utils.exceptions.LockExpiredError: Lock expired for token 73fdf2cf-e...
FAILED tests/units/test_state.py::test_state_manager_lock_warning_threshold_contend - reflex.utils.exceptions.LockExpiredError: Lock expired for token fb0f5b01-7...
=== 2 failed, 3506 passed, 17 skipped, 31 deselected, 76 warnings in 45.51s ====</pre>

python314Packages.spyder-kernels
<pre>  /build/source/spyder_kernels/utils/tests/test_nsview.py:374: PendingDeprecationWarning: the matrix subclass is not the recommended way to represent matrices or deal with linear algebra (see https://docs.scipy.org/doc/numpy/user/numpy-for-matlab-users.html). Please adjust your code to use regular ndarray.
    matrix = np.matrix([[1, 2], [3, 4]])

spyder_kernels/utils/tests/test_nsview.py::test_is_editable_type
  /build/source/spyder_kernels/utils/tests/test_nsview.py:432: PendingDeprecationWarning: the matrix subclass is not the recommended way to represent matrices or deal with linear algebra (see https://docs.scipy.org/doc/numpy/user/numpy-for-matlab-users.html). Please adjust your code to use regular ndarray.
    matrix = np.matrix([[1, 2], [3, 4]])

spyder_kernels/utils/tests/test_nsview.py::test_get_numpy_type
  /build/source/spyder_kernels/utils/tests/test_nsview.py:470: PendingDeprecationWarning: the matrix subclass is not the recommended way to represent matrices or deal with linear algebra (see https://docs.scipy.org/doc/numpy/user/numpy-for-matlab-users.html). Please adjust your code to use regular ndarray.
    matrix = np.matrix([[1, 2], [3, 4]])

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
===Flaky Test Report===

test_cwd_in_sys_path passed 1 out of the required 1 times. Success!

===End Flaky Test Report===
=========================== short test summary info ============================
FAILED spyder_kernels/console/tests/test_console_kernel.py::test_functions_with_locals_in_pdb - AttributeError: &#x27;Frame&#x27; object has no attribute &#x27;f_locals&#x27;. Did you mean: &#x27;...
= 1 failed, 99 passed, 8 skipped, 11 deselected, 67 warnings in 67.66s (0:01:07) =</pre>
