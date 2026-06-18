From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.fakeredis: 2.35.1 -> 2.36.2
Date: Thu, 18 Jun 2026 07:37:48 +0000
Message-ID: <532836.c4739270789@nixpkgs.nixlore.dev>
In-Reply-To: <532836@nixpkgs.nixlore.dev>
References: <532836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532836#issuecomment-4739270789
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 532836`
Commit: `03de0e4314265000c794a6998114ff2b283f54c3`

---
### `x86_64-linux`

  :fast_forward: 10 packages marked as broken and skipped:

- dbx
- python313Packages.geoarrow-pandas
- python313Packages.great-expectations
- python313Packages.llama-index-readers-docling
- python313Packages.reflex-chakra
- python313Packages.wrf-python
- python314Packages.geoarrow-pandas
- python314Packages.great-expectations
- python314Packages.reflex-chakra
- python314Packages.wrf-python

  :x: 3 packages failed to build:

- python313Packages.pyinterp
- python314Packages.opensfm
- python314Packages.pyinterp

  :white_check_mark: 478 packages built:

- adscan
- aider-chat-full
- aider-chat-with-browser
- aider-chat-with-help
- alpaca
- apkleaks
- contact
- convertx
- crewai (python313Packages.crewai)
- cve-bin-tool
- das
- databricks-sql-cli
- deeptools
- flatten-references-graph
- heretic (python313Packages.heretic-llm)
- hp2p
- inventree
- jadx
- langgraph-cli (python313Packages.langgraph-cli)
- lasuite-docs
- lasuite-drive
- lasuite-meet
- libretranslate (python313Packages.libretranslate)
- mapproxy
- marimo (python313Packages.marimo)
- markitdown-mcp
- meshtastic
- mlflow-server
- multiqc
- napari
- newelle
- ome_zarr (python313Packages.ome-zarr)
- open-webui
- overturemaps
- pdm
- pretix
- prowler
- py3dtiles (python313Packages.py3dtiles)
- pyspread
- python313Packages.altair
- python313Packages.amd-quark
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.arviz
- python313Packages.arviz-base
- python313Packages.arviz-plots
- python313Packages.async-geotiff
- python313Packages.ax-platform
- python313Packages.backtesting
- python313Packages.bambi
- python313Packages.basemap
- python313Packages.bokeh
- python313Packages.bqplot
- python313Packages.bqscales
- python313Packages.bsuite
- python313Packages.bumps
- python313Packages.cartopy
- python313Packages.catboost
- python313Packages.cf-xarray
- python313Packages.cltk
- python313Packages.clu
- python313Packages.cmdstanpy
- python313Packages.codecarbon
- python313Packages.coiled
- python313Packages.cometx
- python313Packages.compressai
- python313Packages.corner
- python313Packages.daft
- python313Packages.dash
- python313Packages.dash-bootstrap-components
- python313Packages.dash-bootstrap-templates
- python313Packages.databricks-sdk
- python313Packages.databricks-sql-connector
- python313Packages.datashader
- python313Packages.django-tasks
- python313Packages.dm-sonnet
- python313Packages.dockerflow
- python313Packages.energyflow
- python313Packages.executorch
- python313Packages.experiment-utilities
- python313Packages.explorerscript
- python313Packages.extra-streamlit-components
- python313Packages.fakeredis
- python313Packages.fastai
- python313Packages.fastapi-mail
- python313Packages.fireworks-ai
- python313Packages.folium
- python313Packages.formulaic
- python313Packages.geoarrow-pyarrow
- python313Packages.geoarrow-rust-core
- python313Packages.geoarrow-rust-io
- python313Packages.geodatasets
- python313Packages.geopandas
- python313Packages.geoparquet
- python313Packages.githubkit
- python313Packages.gradio
- python313Packages.great-tables
- python313Packages.hishel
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
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-aws
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-classic
- python313Packages.langchain-community
- python313Packages.langchain-deepseek
- python313Packages.langchain-fireworks
- python313Packages.langchain-mongodb
- python313Packages.langchain-openai
- python313Packages.langchain-xai
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-store-mongodb
- python313Packages.layoutparser
- python313Packages.leidenalg
- python313Packages.lerobot
- python313Packages.libpysal
- python313Packages.lida
- python313Packages.lifelines
- python313Packages.linearmodels
- python313Packages.livelossplot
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
- python313Packages.modelsearch
- python313Packages.momepy
- python313Packages.morecantile
- python313Packages.msticpy
- python313Packages.multiscale-spatial-image
- python313Packages.napari
- python313Packages.narwhals
- python313Packages.nbsmoke
- python313Packages.neurokit2
- python313Packages.niaarm
- python313Packages.niworkflows
- python313Packages.nutpie
- python313Packages.odc-geo
- python313Packages.odc-loader
- python313Packages.odc-stac
- python313Packages.ome-zarr-models
- python313Packages.opensfm
- python313Packages.opentelemetry-instrumentation-redis
- python313Packages.optuna
- python313Packages.optuna-dashboard
- python313Packages.osmnx
- python313Packages.osmpythontools
- python313Packages.pandantic
- python313Packages.pandas-stubs
- python313Packages.pandera
- python313Packages.panel
- python313Packages.pdfplumber
- python313Packages.pint-xarray
- python313Packages.plopp
- python313Packages.plotly
- python313Packages.plotnine
- python313Packages.prophet
- python313Packages.pyannote-audio
- python313Packages.pyannote-pipeline
- python313Packages.pybids
- python313Packages.pybreaker
- python313Packages.pydantic-zarr
- python313Packages.pygmt
- python313Packages.pymc
- python313Packages.pymoo
- python313Packages.pyproj
- python313Packages.pyreadstat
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
- python313Packages.shiny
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
- spyder (python313Packages.spyder)
- python313Packages.spyder-kernels
- python313Packages.sqlframe
- python313Packages.st-pages
- streamlit (python313Packages.streamlit)
- python313Packages.streamlit-avatar
- python313Packages.streamlit-card
- python313Packages.streamlit-echarts
- python313Packages.streamlit-folium
- python313Packages.streamlit-kpi-card
- python313Packages.streamlit-notify
- python313Packages.synergy
- python313Packages.tcia-utils
- python313Packages.templateflow
- python313Packages.tensorflow-datasets
- python313Packages.textacy
- python313Packages.textnets
- python313Packages.torchtune
- python313Packages.traittypes
- python313Packages.translatehtml
- python313Packages.txtai
- python313Packages.unstructured-inference
- python313Packages.vega
- python313Packages.vegafusion
- python313Packages.viser
- python313Packages.vmas
- python313Packages.wagtail
- python313Packages.wagtail-factories
- python313Packages.wagtail-localize
- python313Packages.wagtail-modeladmin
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
- python314Packages.databricks-sql-connector
- python314Packages.datashader
- python314Packages.django-tasks
- python314Packages.dockerflow
- python314Packages.experiment-utilities
- python314Packages.explorerscript
- python314Packages.extra-streamlit-components
- python314Packages.fakeredis
- python314Packages.fastapi-mail
- python314Packages.fireworks-ai
- python314Packages.folium
- python314Packages.formulaic
- python314Packages.geoarrow-pyarrow
- python314Packages.geoarrow-rust-core
- python314Packages.geoarrow-rust-io
- python314Packages.geodatasets
- python314Packages.geopandas
- python314Packages.geoparquet
- python314Packages.githubkit
- python314Packages.gradio
- python314Packages.great-tables
- python314Packages.heretic-llm
- python314Packages.hishel
- python314Packages.holoviews
- python314Packages.hvplot
- python314Packages.igraph
- python314Packages.inequality
- python314Packages.intake
- python314Packages.iplotx
- python314Packages.ipydatagrid
- python314Packages.ipydatawidgets
- python314Packages.itables
- python314Packages.k-diffusion
- python314Packages.kmapper
- python314Packages.labelbox
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-aws
- python314Packages.langchain-azure-dynamic-sessions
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
- python314Packages.modelsearch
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
- python314Packages.opentelemetry-instrumentation-redis
- python314Packages.optuna
- python314Packages.optuna-dashboard
- python314Packages.osmnx
- python314Packages.osmpythontools
- python314Packages.pandantic
- python314Packages.pandas-stubs
- python314Packages.pandera
- python314Packages.panel
- python314Packages.pdfplumber
- python314Packages.pint-xarray
- python314Packages.plopp
- python314Packages.plotly
- python314Packages.plotnine
- python314Packages.prophet
- python314Packages.py3dtiles
- python314Packages.pyannote-audio
- python314Packages.pyannote-pipeline
- python314Packages.pybids
- python314Packages.pybreaker
- python314Packages.pydantic-zarr
- python314Packages.pygmt
- python314Packages.pymoo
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
- python314Packages.spyder
- python314Packages.spyder-kernels
- python314Packages.sqlframe
- python314Packages.st-pages
- python314Packages.streamlit
- python314Packages.streamlit-avatar
- python314Packages.streamlit-card
- python314Packages.streamlit-echarts
- python314Packages.streamlit-folium
- python314Packages.streamlit-kpi-card
- python314Packages.streamlit-notify
- python314Packages.synergy
- python314Packages.tcia-utils
- python314Packages.templateflow
- python314Packages.traittypes
- python314Packages.txtai
- python314Packages.unstructured-inference
- python314Packages.vega
- python314Packages.vegafusion
- python314Packages.viser
- python314Packages.wagtail
- python314Packages.wagtail-factories
- python314Packages.wagtail-localize
- python314Packages.wagtail-modeladmin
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
- skytemple
- spoolman
- sptk
- strictdoc
- supercell-wx
- theharvester
- tocpdf
- tts
- unstructured-api
- weblate
- whisper-ctranslate2

---

Error logs: `x86_64-linux`

python313Packages.pyinterp
<pre>  File &quot;/nix/store/6v260cs0876rrdj5z0f82g0s0cl654ys-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/6v260cs0876rrdj5z0f82g0s0cl654ys-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/w16y0pnha1p2bkbsksilrwrw7l7n3hnx-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/main.py&quot;, line 396 in pytest_runtestloop
  File &quot;/nix/store/6v260cs0876rrdj5z0f82g0s0cl654ys-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/6v260cs0876rrdj5z0f82g0s0cl654ys-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/6v260cs0876rrdj5z0f82g0s0cl654ys-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/w16y0pnha1p2bkbsksilrwrw7l7n3hnx-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/main.py&quot;, line 372 in _main
  File &quot;/nix/store/w16y0pnha1p2bkbsksilrwrw7l7n3hnx-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/main.py&quot;, line 318 in wrap_session
  File &quot;/nix/store/w16y0pnha1p2bkbsksilrwrw7l7n3hnx-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/main.py&quot;, line 365 in pytest_cmdline_main
  File &quot;/nix/store/6v260cs0876rrdj5z0f82g0s0cl654ys-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/6v260cs0876rrdj5z0f82g0s0cl654ys-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/6v260cs0876rrdj5z0f82g0s0cl654ys-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/w16y0pnha1p2bkbsksilrwrw7l7n3hnx-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 199 in main
  File &quot;/nix/store/w16y0pnha1p2bkbsksilrwrw7l7n3hnx-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 223 in console_main
  File &quot;/nix/store/w16y0pnha1p2bkbsksilrwrw7l7n3hnx-python3.13-pytest-9.0.3/lib/python3.13/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._pcg64, numpy.random._generator, numpy.random._mt19937, numpy.random._philox, numpy.random._sfc64, numpy.random.mtrand, pandas._libs.tslibs.ccalendar, pandas._libs.tslibs.np_datetime, pandas._libs.tslibs.dtypes, pandas._libs.tslibs.base, pandas._libs.tslibs.nattype, pandas._libs.tslibs.timezones, pandas._libs.tslibs.fields, pandas._libs.tslibs.timedeltas, pandas._libs.tslibs.tzconversion, pandas._libs.tslibs.timestamps, pandas._libs.properties, pandas._libs.tslibs.offsets, pandas._libs.tslibs.strptime, pandas._libs.tslibs.parsing, pandas._libs.tslibs.conversion, pandas._libs.tslibs.period, pandas._libs.tslibs.vectorized, pandas._libs.ops_dispatch, pandas._libs.missing, pandas._libs.hashtable, pandas._libs.algos, pandas._libs.interval, pandas._libs.lib, pandas._libs.ops, pandas._libs.hashing, pandas._libs.arrays, pandas._libs.tslib, pandas._libs.sparse, pandas._libs.internals, pandas._libs.indexing, pandas._libs.index, pandas._libs.writers, pandas._libs.join, pandas._libs.window.aggregations, pandas._libs.window.indexers, pandas._libs.reshape, pandas._libs.groupby, pandas._libs.json, pandas._libs.parsers, pandas._libs.testing, yaml._yaml (total: 52)
/nix/store/lhcgf2mgd9xpwbffvpvfcdmd7i8amjjp-pytest-check-hook/nix-support/setup-hook: line 23:  1161 Aborted                    (core dumped) /nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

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
=========== 2 failed, 250 passed, 1 deselected in 109.68s (0:01:49) ============</pre>

python314Packages.pyinterp
<pre>  File &quot;/nix/store/cm5a4s84qhm02lg47w2jgbwk3gg75s5s-python3.14-pytest-9.0.3/lib/python3.14/site-packages/_pytest/config/__init__.py&quot;, line 223 in console_main
  File &quot;/nix/store/cm5a4s84qhm02lg47w2jgbwk3gg75s5s-python3.14-pytest-9.0.3/lib/python3.14/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Current thread&#x27;s C stack trace (most recent call first):
  Binary file &quot;/nix/store/zrx2128nk8aadnvhjc3n8za9hw08hqx9-python3-3.14.4/lib/libpython3.14.so.1.0&quot;, at _Py_DumpStack+0x46 [0x7ffff7b83946]
  Binary file &quot;/nix/store/zrx2128nk8aadnvhjc3n8za9hw08hqx9-python3-3.14.4/lib/libpython3.14.so.1.0&quot;, at +0x3a349c [0x7ffff7ba349c]
  Binary file &quot;/nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6&quot;, at +0x42790 [0x7ffff7442790]
  Binary file &quot;/nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6&quot;, at +0x9fdcc [0x7ffff749fdcc]
  Binary file &quot;/nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6&quot;, at gsignal+0x1e [0x7ffff744265e]
  Binary file &quot;/nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6&quot;, at abort+0x26 [0x7ffff7429350]
  Binary file &quot;/nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6&quot;, at +0x2a3c8 [0x7ffff742a3c8]
  Binary file &quot;/nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6&quot;, at +0xaaa15 [0x7ffff74aaa15]
  Binary file &quot;/nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6&quot;, at +0xb0056 [0x7ffff74b0056]
  Binary file &quot;/nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6&quot;, at +0x9dbfd [0x7ffff749dbfd]
  Binary file &quot;/nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6&quot;, at +0x12563c [0x7ffff752563c]

Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._pcg64, numpy.random._generator, numpy.random._mt19937, numpy.random._philox, numpy.random._sfc64, numpy.random.mtrand, pandas._libs.tslibs.ccalendar, pandas._libs.tslibs.np_datetime, pandas._libs.tslibs.dtypes, pandas._libs.tslibs.base, pandas._libs.tslibs.nattype, pandas._libs.tslibs.timezones, pandas._libs.tslibs.fields, pandas._libs.tslibs.timedeltas, pandas._libs.tslibs.tzconversion, pandas._libs.tslibs.timestamps, pandas._libs.properties, pandas._libs.tslibs.offsets, pandas._libs.tslibs.strptime, pandas._libs.tslibs.parsing, pandas._libs.tslibs.conversion, pandas._libs.tslibs.period, pandas._libs.tslibs.vectorized, pandas._libs.ops_dispatch, pandas._libs.missing, pandas._libs.hashtable, pandas._libs.algos, pandas._libs.interval, pandas._libs.lib, pandas._libs.ops, pandas._libs.hashing, pandas._libs.arrays, pandas._libs.tslib, pandas._libs.sparse, pandas._libs.internals, pandas._libs.indexing, pandas._libs.index, pandas._libs.writers, pandas._libs.join, pandas._libs.window.aggregations, pandas._libs.window.indexers, pandas._libs.reshape, pandas._libs.groupby, pandas._libs.json, pandas._libs.parsers, pandas._libs.testing, yaml._yaml (total: 52)
/nix/store/26fxrsbzpg715ibj309g2x0asaw3i378-pytest-check-hook/nix-support/setup-hook: line 23:  1161 Aborted                    (core dumped) /nix/store/zrx2128nk8aadnvhjc3n8za9hw08hqx9-python3-3.14.4/bin/python3.14 &quot;${flagsArray[@]}&quot;</pre>
