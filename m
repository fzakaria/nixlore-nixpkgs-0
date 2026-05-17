From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mirakuru: increase darwin test timeout
Date: Sun, 17 May 2026 16:05:04 +0000
Message-ID: <514828.c4471313295@nixpkgs.nixlore.dev>
In-Reply-To: <514828@nixpkgs.nixlore.dev>
References: <514828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514828#issuecomment-4471313295
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 514828`
Commit: `9632df5681e5a9472271e18bd47c50d7ab62cfa3`

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- picosnitch
- picosnitch.dist
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python314Packages.reflex-chakra
- python314Packages.reflex-chakra.dist

  :x: 13 packages failed to build:

- python313Packages.bambi
- python313Packages.bambi.dist
- python313Packages.cartopy
- python313Packages.cartopy.dist
- python313Packages.swh-scheduler
- python313Packages.swh-scheduler.dist
- python314Packages.cartopy
- python314Packages.cartopy.dist
- python314Packages.opensfm
- python314Packages.opensfm.dist
- python314Packages.swh-scheduler
- python314Packages.swh-scheduler.dist
- swh

  :white_check_mark: 795 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- alpaca
- apkleaks
- apkleaks.dist
- canaille
- canaille.dist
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
- flatten-references-graph
- flatten-references-graph.dist
- heretic (python313Packages.heretic-llm)
- heretic.dist (python313Packages.heretic-llm.dist)
- hp2p
- jadx
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- mapproxy
- mapproxy.dist
- marimo (python313Packages.marimo)
- marimo.dist (python313Packages.marimo.dist)
- meshtastic
- meshtastic.dist
- mlflow-server
- mlflow-server.dist
- multiqc
- multiqc.dist
- napari
- napari.dist
- newelle
- ome_zarr (python313Packages.ome-zarr)
- ome_zarr.dist (python313Packages.ome-zarr.dist)
- oterm
- oterm.dist
- overturemaps
- overturemaps.dist
- prowler
- prowler.dist
- py3dtiles (python313Packages.py3dtiles)
- py3dtiles.dist (python313Packages.py3dtiles.dist)
- pyspread
- pyspread.dist
- python313Packages.aiosql
- python313Packages.aiosql.dist
- python313Packages.aiosql.doc
- python313Packages.altair
- python313Packages.altair.dist
- python313Packages.amd-quark
- python313Packages.amd-quark.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.argostranslate
- python313Packages.argostranslate.dist
- python313Packages.arviz
- python313Packages.arviz-base
- python313Packages.arviz-base.dist
- python313Packages.arviz-plots
- python313Packages.arviz-plots.dist
- python313Packages.arviz.dist
- python313Packages.async-geotiff
- python313Packages.async-geotiff.dist
- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python313Packages.backtesting
- python313Packages.backtesting.dist
- python313Packages.basemap
- python313Packages.basemap.dist
- python313Packages.bokeh
- python313Packages.bokeh.dist
- python313Packages.bqplot
- python313Packages.bqplot.dist
- python313Packages.bqscales
- python313Packages.bqscales.dist
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.bumps
- python313Packages.bumps.dist
- python313Packages.cf-xarray
- python313Packages.cf-xarray.dist
- python313Packages.cltk
- python313Packages.cltk.dist
- python313Packages.clu
- python313Packages.clu.dist
- python313Packages.cmdstanpy
- python313Packages.cmdstanpy.dist
- python313Packages.coiled
- python313Packages.coiled.dist
- python313Packages.compressai
- python313Packages.compressai.dist
- python313Packages.corner
- python313Packages.corner.dist
- python313Packages.dash
- python313Packages.dash-bootstrap-components
- python313Packages.dash-bootstrap-components.dist
- python313Packages.dash-bootstrap-templates
- python313Packages.dash-bootstrap-templates.dist
- python313Packages.dash.dist
- python313Packages.datashader
- python313Packages.datashader.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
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
- python313Packages.ipydatagrid
- python313Packages.ipydatagrid.dist
- python313Packages.ipydatawidgets
- python313Packages.ipydatawidgets.dist
- python313Packages.itables
- python313Packages.itables.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.kmapper
- python313Packages.kmapper.dist
- python313Packages.kokoro
- python313Packages.kokoro.dist
- python313Packages.labelbox
- python313Packages.labelbox.dist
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
- python313Packages.llama-cloud
- python313Packages.llama-cloud.dist
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-cli.dist
- python313Packages.llama-index-core
- python313Packages.llama-index-core.dist
- python313Packages.llama-index-embeddings-google-genai
- python313Packages.llama-index-embeddings-google-genai.dist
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
- python313Packages.llama-index-legacy
- python313Packages.llama-index-legacy.dist
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-ollama.dist
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-llms-openai-like.dist
- python313Packages.llama-index-llms-openai.dist
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-node-parser-docling.dist
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-readers-database.dist
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-json.dist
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
- python313Packages.mapclassify
- python313Packages.mapclassify.dist
- python313Packages.meshtastic
- python313Packages.meshtastic.dist
- python313Packages.mirakuru
- python313Packages.mirakuru.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.momepy
- python313Packages.momepy.dist
- python313Packages.morecantile
- python313Packages.morecantile.dist
- python313Packages.msticpy
- python313Packages.msticpy.dist
- python313Packages.multiscale-spatial-image
- python313Packages.multiscale-spatial-image.dist
- python313Packages.napari
- python313Packages.napari.dist
- python313Packages.narwhals
- python313Packages.narwhals.dist
- python313Packages.nbsmoke
- python313Packages.nbsmoke.dist
- python313Packages.neurokit2
- python313Packages.neurokit2.dist
- python313Packages.niaarm
- python313Packages.niaarm.dist
- python313Packages.niworkflows
- python313Packages.niworkflows.dist
- python313Packages.nutpie
- python313Packages.nutpie.dist
- python313Packages.odc-geo
- python313Packages.odc-geo.dist
- python313Packages.odc-loader
- python313Packages.odc-loader.dist
- python313Packages.odc-stac
- python313Packages.odc-stac.dist
- python313Packages.ome-zarr-models
- python313Packages.ome-zarr-models.dist
- python313Packages.opensfm
- python313Packages.opensfm.dist
- python313Packages.optuna
- python313Packages.optuna-dashboard
- python313Packages.optuna-dashboard.dist
- python313Packages.optuna.dist
- python313Packages.osmnx
- python313Packages.osmnx.dist
- python313Packages.osmpythontools
- python313Packages.osmpythontools.dist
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
- python313Packages.pint-xarray
- python313Packages.pint-xarray.dist
- python313Packages.plopp
- python313Packages.plopp.dist
- python313Packages.plotly
- python313Packages.plotly.dist
- python313Packages.plotnine
- python313Packages.plotnine.dist
- python313Packages.prophet
- python313Packages.prophet.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
- python313Packages.pybids
- python313Packages.pybids.dist
- python313Packages.pydantic-zarr
- python313Packages.pydantic-zarr.dist
- python313Packages.pygmt
- python313Packages.pygmt.dist
- python313Packages.pyinterp
- python313Packages.pyinterp.dist
- python313Packages.pymc
- python313Packages.pymc.dist
- python313Packages.pymoo
- python313Packages.pymoo.dist
- python313Packages.pyproj
- python313Packages.pyproj.dist
- python313Packages.pyreadstat
- python313Packages.pyreadstat.dist
- python313Packages.pytest-postgresql
- python313Packages.pytest-postgresql.dist
- python313Packages.pythreejs
- python313Packages.pythreejs.dist
- python313Packages.qcodes
- python313Packages.qcodes-contrib-drivers
- python313Packages.qcodes-contrib-drivers.dist
- python313Packages.qcodes.dist
- python313Packages.reflex
- python313Packages.reflex.dist
- python313Packages.rio-tiler
- python313Packages.rio-tiler.dist
- python313Packages.rioxarray
- python313Packages.rioxarray.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.sasmodels
- python313Packages.sasmodels.dist
- python313Packages.scikit-tda
- python313Packages.scikit-tda.dist
- python313Packages.scipp
- python313Packages.scipp.dist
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
- python313Packages.spatial-image
- python313Packages.spatial-image.dist
- spyder (python313Packages.spyder)
- python313Packages.spyder-kernels
- python313Packages.spyder-kernels.dist
- spyder.dist (python313Packages.spyder.dist)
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
- python313Packages.swh-storage
- python313Packages.swh-storage.dist
- python313Packages.swh-web-client
- python313Packages.swh-web-client.dist
- python313Packages.synergy
- python313Packages.synergy.dist
- python313Packages.tcia-utils
- python313Packages.tcia-utils.dist
- python313Packages.templateflow
- python313Packages.templateflow.dist
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist
- python313Packages.textacy
- python313Packages.textacy.dist
- python313Packages.textnets
- python313Packages.textnets.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python313Packages.traittypes
- python313Packages.traittypes.dist
- python313Packages.translatehtml
- python313Packages.translatehtml.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python313Packages.vega
- python313Packages.vega.dist
- python313Packages.vegafusion
- python313Packages.vegafusion.dist
- python313Packages.vmas
- python313Packages.vmas.dist
- python313Packages.wandb
- python313Packages.wandb.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python313Packages.wktutils
- python313Packages.wktutils.dist
- python313Packages.xarray
- python313Packages.xarray-dataclass
- python313Packages.xarray-dataclass.dist
- python313Packages.xarray-dataclasses
- python313Packages.xarray-dataclasses.dist
- python313Packages.xarray-einstats
- python313Packages.xarray-einstats.dist
- python313Packages.xarray.dist
- python313Packages.xclim
- python313Packages.xclim.dist
- python314Packages.aiosql
- python314Packages.aiosql.dist
- python314Packages.aiosql.doc
- python314Packages.altair
- python314Packages.altair.dist
- python314Packages.amd-quark
- python314Packages.amd-quark.dist
- python314Packages.arviz-base
- python314Packages.arviz-base.dist
- python314Packages.arviz-plots
- python314Packages.arviz-plots.dist
- python314Packages.async-geotiff
- python314Packages.async-geotiff.dist
- python314Packages.ax-platform
- python314Packages.ax-platform.dist
- python314Packages.backtesting
- python314Packages.backtesting.dist
- python314Packages.basemap
- python314Packages.basemap.dist
- python314Packages.bokeh
- python314Packages.bokeh.dist
- python314Packages.bqplot
- python314Packages.bqplot.dist
- python314Packages.bqscales
- python314Packages.bqscales.dist
- python314Packages.bsuite
- python314Packages.bsuite.dist
- python314Packages.bumps
- python314Packages.bumps.dist
- python314Packages.cf-xarray
- python314Packages.cf-xarray.dist
- python314Packages.cmdstanpy
- python314Packages.cmdstanpy.dist
- python314Packages.coiled
- python314Packages.coiled.dist
- python314Packages.compressai
- python314Packages.compressai.dist
- python314Packages.crewai
- python314Packages.crewai.dist
- python314Packages.dash
- python314Packages.dash-bootstrap-components
- python314Packages.dash-bootstrap-components.dist
- python314Packages.dash-bootstrap-templates
- python314Packages.dash-bootstrap-templates.dist
- python314Packages.dash.dist
- python314Packages.datashader
- python314Packages.datashader.dist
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
- python314Packages.heretic-llm
- python314Packages.heretic-llm.dist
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
- python314Packages.ipydatagrid
- python314Packages.ipydatagrid.dist
- python314Packages.ipydatawidgets
- python314Packages.ipydatawidgets.dist
- python314Packages.itables
- python314Packages.itables.dist
- python314Packages.k-diffusion
- python314Packages.k-diffusion.dist
- python314Packages.kmapper
- python314Packages.kmapper.dist
- python314Packages.labelbox
- python314Packages.labelbox.dist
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
- python314Packages.meshtastic
- python314Packages.meshtastic.dist
- python314Packages.mirakuru
- python314Packages.mirakuru.dist
- python314Packages.mlcroissant
- python314Packages.mlcroissant.dist
- python314Packages.mlflow
- python314Packages.mlflow.dist
- python314Packages.mmcv
- python314Packages.mmcv.dist
- python314Packages.mmengine
- python314Packages.mmengine.dist
- python314Packages.momepy
- python314Packages.momepy.dist
- python314Packages.morecantile
- python314Packages.morecantile.dist
- python314Packages.msticpy
- python314Packages.msticpy.dist
- python314Packages.multiscale-spatial-image
- python314Packages.multiscale-spatial-image.dist
- python314Packages.napari
- python314Packages.napari.dist
- python314Packages.narwhals
- python314Packages.narwhals.dist
- python314Packages.nbsmoke
- python314Packages.nbsmoke.dist
- python314Packages.neurokit2
- python314Packages.neurokit2.dist
- python314Packages.niaarm
- python314Packages.niaarm.dist
- python314Packages.niworkflows
- python314Packages.niworkflows.dist
- python314Packages.odc-geo
- python314Packages.odc-geo.dist
- python314Packages.odc-loader
- python314Packages.odc-loader.dist
- python314Packages.odc-stac
- python314Packages.odc-stac.dist
- python314Packages.ome-zarr-models
- python314Packages.ome-zarr-models.dist
- python314Packages.optuna
- python314Packages.optuna-dashboard
- python314Packages.optuna-dashboard.dist
- python314Packages.optuna.dist
- python314Packages.osmnx
- python314Packages.osmnx.dist
- python314Packages.osmpythontools
- python314Packages.osmpythontools.dist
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
- python314Packages.pint-xarray
- python314Packages.pint-xarray.dist
- python314Packages.plopp
- python314Packages.plopp.dist
- python314Packages.plotly
- python314Packages.plotly.dist
- python314Packages.plotnine
- python314Packages.plotnine.dist
- python314Packages.prophet
- python314Packages.prophet.dist
- python314Packages.py3dtiles
- python314Packages.py3dtiles.dist
- python314Packages.pyannote-audio
- python314Packages.pyannote-audio.dist
- python314Packages.pyannote-pipeline
- python314Packages.pyannote-pipeline.dist
- python314Packages.pybids
- python314Packages.pybids.dist
- python314Packages.pydantic-zarr
- python314Packages.pydantic-zarr.dist
- python314Packages.pygmt
- python314Packages.pygmt.dist
- python314Packages.pyinterp
- python314Packages.pyinterp.dist
- python314Packages.pymoo
- python314Packages.pymoo.dist
- python314Packages.pyproj
- python314Packages.pyproj.dist
- python314Packages.pyreadstat
- python314Packages.pyreadstat.dist
- python314Packages.pytest-postgresql
- python314Packages.pytest-postgresql.dist
- python314Packages.pythreejs
- python314Packages.pythreejs.dist
- python314Packages.qcodes
- python314Packages.qcodes-contrib-drivers
- python314Packages.qcodes-contrib-drivers.dist
- python314Packages.qcodes.dist
- python314Packages.reflex
- python314Packages.reflex.dist
- python314Packages.rio-tiler
- python314Packages.rio-tiler.dist
- python314Packages.rioxarray
- python314Packages.rioxarray.dist
- python314Packages.sagemaker-mlflow
- python314Packages.sagemaker-mlflow.dist
- python314Packages.sasmodels
- python314Packages.sasmodels.dist
- python314Packages.scikit-tda
- python314Packages.scikit-tda.dist
- python314Packages.scipp
- python314Packages.scipp.dist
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
- python314Packages.spatial-image
- python314Packages.spatial-image.dist
- python314Packages.spyder
- python314Packages.spyder-kernels
- python314Packages.spyder-kernels.dist
- python314Packages.spyder.dist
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
- python314Packages.swh-auth
- python314Packages.swh-auth.dist
- python314Packages.swh-core
- python314Packages.swh-core.dist
- python314Packages.swh-export
- python314Packages.swh-export.dist
- python314Packages.swh-journal
- python314Packages.swh-journal.dist
- python314Packages.swh-objstorage
- python314Packages.swh-objstorage.dist
- python314Packages.swh-scanner
- python314Packages.swh-scanner.dist
- python314Packages.swh-storage
- python314Packages.swh-storage.dist
- python314Packages.swh-web-client
- python314Packages.swh-web-client.dist
- python314Packages.synergy
- python314Packages.synergy.dist
- python314Packages.tcia-utils
- python314Packages.tcia-utils.dist
- python314Packages.templateflow
- python314Packages.templateflow.dist
- python314Packages.traittypes
- python314Packages.traittypes.dist
- python314Packages.txtai
- python314Packages.txtai.dist
- python314Packages.unstructured-inference
- python314Packages.unstructured-inference.dist
- python314Packages.vega
- python314Packages.vega.dist
- python314Packages.vegafusion
- python314Packages.vegafusion.dist
- python314Packages.wandb
- python314Packages.wandb.dist
- python314Packages.whisperx
- python314Packages.whisperx.dist
- python314Packages.wktutils
- python314Packages.wktutils.dist
- python314Packages.xarray
- python314Packages.xarray-dataclass
- python314Packages.xarray-dataclass.dist
- python314Packages.xarray-dataclasses
- python314Packages.xarray-dataclasses.dist
- python314Packages.xarray-einstats
- python314Packages.xarray-einstats.dist
- python314Packages.xarray.dist
- python314Packages.xclim
- python314Packages.xclim.dist
- quark-engine
- quark-engine.dist
- rembg
- rembg.dist
- sasview
- sasview.dist
- skytemple
- skytemple.dist
- sptk
- strictdoc
- strictdoc.dist
- supercell-wx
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

python313Packages.bambi
<pre>adding &#x27;bambi/terms/utils.py&#x27;
adding &#x27;bambi-0.17.2.dist-info/licenses/LICENSE&#x27;
adding &#x27;bambi-0.17.2.dist-info/METADATA&#x27;
adding &#x27;bambi-0.17.2.dist-info/WHEEL&#x27;
adding &#x27;bambi-0.17.2.dist-info/top_level.txt&#x27;
adding &#x27;bambi-0.17.2.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built bambi-0.17.2-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/bambi-0.17.2...OK
Repacking wheel as ./bambi-0.17.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for bambi-0.17.2-py3-none-any.whl
  - arviz-plots&lt;1,&gt;=0.8.0 not satisfied by version 1.1.0
  - pymc&lt;6,&gt;=5.27.0 not satisfied by version 6.0.0</pre>

python313Packages.cartopy
<pre>FAILED tests/mpl/test_axes.py::test_geoaxes_no_subslice - Failed: Error: Image files did not match.
FAILED tests/mpl/test_axes.py::test_geoaxes_set_boundary_clipping - Failed: Error: Image files did not match.
FAILED tests/mpl/test_contour.py::test_plot_after_contour_doesnt_shrink[contour] - AssertionError:
FAILED tests/mpl/test_gridliner.py::test_gridliner_labels_zoom - assert [&lt;cartopy.mpl...0244e50&gt;, ...] == [&lt;cartopy.mpl...0244e50&gt;, ...]
FAILED tests/mpl/test_images.py::test_imshow - Failed: Error: Image files did not match.
FAILED tests/mpl/test_images.py::test_stock_img - Failed: Error: Image files did not match.
FAILED tests/mpl/test_images.py::test_pil_Image - Failed: Error: Image files did not match.
FAILED tests/mpl/test_images.py::test_background_img - Failed: Error: Image files did not match.
FAILED tests/mpl/test_mpl_integration.py::test_cursor_values - AssertionError: assert b&#x27;-181.5, 50 ... 178.500000E)&#x27; == b&#x27;-181.5, 50 ... 1...
FAILED tests/mpl/test_pseudo_color.py::test_pcolormesh_datalim - AssertionError:
FAILED tests/mpl/test_set_extent.py::test_extents - AssertionError:
FAILED tests/mpl/test_set_extent.py::test_get_extent - AssertionError:
FAILED tests/mpl/test_ticker.py::test_LatitudeFormatter_mercator - AssertionError: assert [&#x27;79.8166°S&#x27;,....7746°N&#x27;, ...] == [&#x27;80°S&#x27;, &#x27;60°..., ...
FAILED tests/test_crs_transform_vectors.py::TestTransformVectors::test_invalid_y_domain - AssertionError:
FAILED tests/test_crs_transform_vectors.py::TestTransformVectors::test_invalid_xy_domain_corner - AssertionError:
FAILED tests/test_polygon.py::TestMisc::test_infinite_loop_bounds[InterruptedGoodeHomolosine] - assert 3148724.315906706 == nan ± ???
FAILED tests/test_polygon.py::TestMisc::test_infinite_loop_bounds[Mollweide] - assert 0.0 == nan ± ???
FAILED tests/test_polygon.py::TestMisc::test_tiny_point_between_boundary_points - AssertionError: Got area 85832.84574015415, expecting ~81336
FAILED tests/test_vector_transform.py::Test_vector_scalar_to_grid::test_with_transform - AssertionError:
= 39 failed, 625 passed, 7 skipped, 219 deselected, 2 xfailed, 7 warnings in 15.95s =</pre>

python313Packages.swh-scheduler
<pre>  +     &#x27;kwargs&#x27;: &#x27;[Filtered]&#x27;,
  -     &#x27;args&#x27;: [
  -         &#x27;arg&#x27;,
  -     ],
  -     &#x27;kwargs&#x27;: {
  -         &#x27;kwarg&#x27;: &#x27;kwarg&#x27;,
  -     },
        &#x27;task_name&#x27;: &#x27;swh.scheduler.tests.tasks.error&#x27;,
    }
====== 2 failed, 660 passed, 1 xfailed, 349 warnings in 128.00s (0:02:08) ======
stopping postgresql
waiting for server to shut down....2026-05-17 15:58:16.975 UTC [523] LOG:  received fast shutdown request
2026-05-17 15:58:16.975 UTC [523] LOG:  aborting any active transactions
2026-05-17 15:58:16.977 UTC [523] LOG:  background worker &quot;logical replication launcher&quot; (PID 529) exited with exit code 1
2026-05-17 15:58:16.977 UTC [524] LOG:  shutting down
2026-05-17 15:58:16.977 UTC [524] LOG:  checkpoint starting: shutdown immediate
2026-05-17 15:58:16.988 UTC [524] LOG:  checkpoint complete: wrote 975 buffers (6.0%); 0 WAL file(s) added, 0 removed, 0 recycled; write=0.011 s, sync=0.001 s, total=0.012 s; sync files=317, longest=0.001 s, average=0.000 s; distance=4507 kB, estimate=4507 kB; lsn=0/1953688, redo lsn=0/1953688
2026-05-17 15:58:16.996 UTC [523] LOG:  database system is shut down
 done
server stopped</pre>

python314Packages.cartopy
<pre>FAILED tests/mpl/test_axes.py::test_geoaxes_no_subslice - Failed: Error: Image files did not match.
FAILED tests/mpl/test_axes.py::test_geoaxes_set_boundary_clipping - Failed: Error: Image files did not match.
FAILED tests/mpl/test_contour.py::test_plot_after_contour_doesnt_shrink[contour] - AssertionError:
FAILED tests/mpl/test_gridliner.py::test_gridliner_labels_zoom - assert [&lt;cartopy.mpl...b7540c0&gt;, ...] == [&lt;cartopy.mpl...b7540c0&gt;, ...]
FAILED tests/mpl/test_images.py::test_imshow - Failed: Error: Image files did not match.
FAILED tests/mpl/test_images.py::test_stock_img - Failed: Error: Image files did not match.
FAILED tests/mpl/test_images.py::test_pil_Image - Failed: Error: Image files did not match.
FAILED tests/mpl/test_images.py::test_background_img - Failed: Error: Image files did not match.
FAILED tests/mpl/test_mpl_integration.py::test_cursor_values - AssertionError: assert b&#x27;-181.5, 50 ... 178.500000E)&#x27; == b&#x27;-181.5, 50 ... 1...
FAILED tests/mpl/test_pseudo_color.py::test_pcolormesh_datalim - AssertionError:
FAILED tests/mpl/test_set_extent.py::test_extents - AssertionError:
FAILED tests/mpl/test_set_extent.py::test_get_extent - AssertionError:
FAILED tests/mpl/test_ticker.py::test_LatitudeFormatter_mercator - AssertionError: assert [&#x27;79.8166°S&#x27;,....7746°N&#x27;, ...] == [&#x27;80°S&#x27;, &#x27;60°..., ...
FAILED tests/test_crs_transform_vectors.py::TestTransformVectors::test_invalid_y_domain - AssertionError:
FAILED tests/test_crs_transform_vectors.py::TestTransformVectors::test_invalid_xy_domain_corner - AssertionError:
FAILED tests/test_polygon.py::TestMisc::test_infinite_loop_bounds[InterruptedGoodeHomolosine] - assert 3148724.315906706 == nan ± ???
FAILED tests/test_polygon.py::TestMisc::test_infinite_loop_bounds[Mollweide] - assert 0.0 == nan ± ???
FAILED tests/test_polygon.py::TestMisc::test_tiny_point_between_boundary_points - AssertionError: Got area 85832.84574015415, expecting ~81336
FAILED tests/test_vector_transform.py::Test_vector_scalar_to_grid::test_with_transform - AssertionError:
= 39 failed, 625 passed, 7 skipped, 219 deselected, 2 xfailed, 7 warnings in 14.99s =</pre>

python314Packages.opensfm
<pre>
    def test_shot_view_ref_count() -&gt; None:
        &quot;&quot;&quot;Test that accessing shots via shot views maintains the map alive.&quot;&quot;&quot;
        rec = types.Reconstruction()
        camera1 = pygeometry.Camera.create_spherical()
        camera1.id = &quot;camera1&quot;
        rec.add_camera(camera1)
        rec.create_shot(&quot;shot1&quot;, &quot;camera1&quot;, pygeometry.Pose())
        rec.create_shot(&quot;shot2&quot;, &quot;camera1&quot;, pygeometry.Pose())

        # The reconstruction has ref count = 2
        count = sys.getrefcount(rec)
&gt;       assert count == 2
E       assert 1 == 2

opensfm/test/test_types.py:293: AssertionError
=========================== short test summary info ============================
FAILED opensfm/test/test_commands.py::test_run_all - _pickle.UnpicklingError: global &#x27;numpy._core.numeric._frombuffer&#x27; is forbidden
FAILED opensfm/test/test_types.py::test_shot_view_ref_count - assert 1 == 2
================= 2 failed, 250 passed, 1 deselected in 59.35s =================</pre>

python314Packages.swh-scheduler
<pre>  +     &#x27;kwargs&#x27;: &#x27;[Filtered]&#x27;,
  -     &#x27;args&#x27;: [
  -         &#x27;arg&#x27;,
  -     ],
  -     &#x27;kwargs&#x27;: {
  -         &#x27;kwarg&#x27;: &#x27;kwarg&#x27;,
  -     },
        &#x27;task_name&#x27;: &#x27;swh.scheduler.tests.tasks.error&#x27;,
    }
====== 2 failed, 660 passed, 1 xfailed, 350 warnings in 119.94s (0:01:59) ======
stopping postgresql
waiting for server to shut down....2026-05-17 16:03:13.299 UTC [523] LOG:  received fast shutdown request
2026-05-17 16:03:13.299 UTC [523] LOG:  aborting any active transactions
2026-05-17 16:03:13.300 UTC [523] LOG:  background worker &quot;logical replication launcher&quot; (PID 529) exited with exit code 1
2026-05-17 16:03:13.300 UTC [524] LOG:  shutting down
2026-05-17 16:03:13.300 UTC [524] LOG:  checkpoint starting: shutdown immediate
2026-05-17 16:03:13.311 UTC [524] LOG:  checkpoint complete: wrote 975 buffers (6.0%); 0 WAL file(s) added, 0 removed, 0 recycled; write=0.010 s, sync=0.001 s, total=0.011 s; sync files=317, longest=0.001 s, average=0.000 s; distance=4507 kB, estimate=4507 kB; lsn=0/1953688, redo lsn=0/1953688
2026-05-17 16:03:13.319 UTC [523] LOG:  database system is shut down
 done
server stopped</pre>
