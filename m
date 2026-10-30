From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-cloud-datacatalog: 3.31.0 -> 3.32.0
Date: Fri, 30 Oct 2026 03:33:08 +0000
Message-ID: <580515.c6514295349@nixpkgs.nixlore.dev>
In-Reply-To: <580515@nixpkgs.nixlore.dev>
References: <580515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580515#issuecomment-6514295349
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 580515 --checkout commit`
Commit: `01acdb2be0861def919b428f23199b4bd29e98d0`

---
### `aarch64-darwin`

  ⏩ 25 packages marked as broken and skipped:

- checkov
- openllm
- piper-tts
- python313Packages.kokoro
- python313Packages.langchain-huggingface
- python313Packages.llm-sentence-transformers
- python313Packages.manifest-ml
- python313Packages.daft
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.mlcroissant
- python313Packages.pymc
- python313Packages.sentence-transformers
- python313Packages.skorch
- python314Packages.bentoml
- python314Packages.kokoro
- python314Packages.langchain-huggingface
- python314Packages.llm-sentence-transformers
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.manifest-ml
- python314Packages.mlcroissant
- python314Packages.daft
- python314Packages.pymc
- python314Packages.sentence-transformers
- python314Packages.skorch
- wyoming-piper

  ⏩ 21 packages present in ofBorg's evaluation, but not found in the checkout:

- aclpubcheck
- markitdown
- pandera
- python313Packages.albumentationsx
- python313Packages.alphashape
- python313Packages.derivative
- python313Packages.earth2studio
- python313Packages.pygrib
- python313Packages.pysindy
- python313Packages.ruida-pa
- python313Packages.skggm
- python313Packages.sweeps
- python314Packages.albumentationsx
- python314Packages.alphashape
- python314Packages.derivative
- python314Packages.earth2studio
- python314Packages.pygrib
- python314Packages.pysindy
- python314Packages.ruida-pa
- python314Packages.skggm
- python314Packages.sweeps

  ❌ 506 packages failed to build:

- beatprints
- beets (python314Packages.beets)
- apkleaks
- cai
- das
- flatten-references-graph
- exegol
- deeptools
- jadx
- cve-bin-tool
- heretic (python314Packages.heretic-llm)
- marimo (python314Packages.marimo)
- mapproxy
- mlflow-server
- molbar (python314Packages.molbar)
- multiqc
- ome_zarr (python314Packages.ome-zarr)
- markitdown-mcp
- overturemaps
- harlequin
- libretranslate (python314Packages.libretranslate)
- prowler
- python313Packages.apache-beam
- python313Packages.altair
- python313Packages.apricot-select
- paperless-ngx
- python313Packages.amd-quark
- python313Packages.arviz-base
- python313Packages.arviz-plots
- python313Packages.async-geotiff
- python313Packages.backtesting
- python313Packages.basemap
- python313Packages.bayesian-optimization
- python313Packages.beat-this
- python313Packages.beetcamp
- python313Packages.beets
- python313Packages.argos-translate-files
- python313Packages.biosppy
- python313Packages.bokeh
- python313Packages.bentoml
- python313Packages.bqscales
- python313Packages.bqplot
- python313Packages.bumps
- python313Packages.captum
- python313Packages.bsuite
- python313Packages.cartopy
- python313Packages.category-encoders
- python313Packages.cf-xarray
- python313Packages.argostranslate
- python313Packages.cltk
- python313Packages.catboost
- python313Packages.codecarbon
- python313Packages.cmdstanpy
- python313Packages.cometx
- python313Packages.corner
- python313Packages.cyclebane
- python313Packages.compressai
- python313Packages.dash
- python313Packages.dash-bootstrap-components
- python313Packages.dash-bootstrap-templates
- python313Packages.dask-glm
- python313Packages.dask-ml
- python313Packages.datashader
- python313Packages.dbt-bigquery
- python313Packages.dscribe
- python313Packages.arviz
- python313Packages.encodec
- python313Packages.experiment-utilities
- python313Packages.explorerscript
- python313Packages.energyflow
- python313Packages.extra-streamlit-components
- python313Packages.fastcan
- python313Packages.fireworks-ai
- python313Packages.flowmc
- python313Packages.flyingsquid
- python313Packages.folium
- python313Packages.formulaic
- python313Packages.geoarrow-pyarrow
- python313Packages.geoarrow-rust-core
- python313Packages.geoarrow-rust-io
- python313Packages.geodatasets
- python313Packages.geopandas
- python313Packages.geoparquet
- python313Packages.google-cloud-bigquery
- python313Packages.google-cloud-datacatalog
- python313Packages.gpytorch
- python313Packages.grad-cam
- python313Packages.great-tables
- python313Packages.harlequin-bigquery
- python313Packages.heretic-llm
- python313Packages.holoviews
- python313Packages.hvplot
- python313Packages.igraph
- python313Packages.imagededup
- python313Packages.inequality
- python313Packages.intake
- python313Packages.iplotx
- python313Packages.ipydatagrid
- python313Packages.ipydatawidgets
- python313Packages.itables
- python313Packages.jaxopt
- python313Packages.cnvkit
- python313Packages.fastai
- python313Packages.kmapper
- python313Packages.kotsu
- python313Packages.labelbox
- python313Packages.langchain-fireworks
- python313Packages.k-diffusion
- python313Packages.layoutparser
- python313Packages.leidenalg
- python313Packages.libpysal
- python313Packages.librosa
- python313Packages.lifelines
- python313Packages.lime
- python313Packages.linearmodels
- python313Packages.livelossplot
- python313Packages.libretranslate
- python313Packages.mapclassify
- python313Packages.lm-eval
- python313Packages.marimo
- python313Packages.mhcflurry
- python313Packages.mindsdb-evaluator
- python313Packages.mlrose
- python313Packages.mlxtend
- python313Packages.mlx-lm
- python313Packages.mlflow
- python313Packages.molbar
- python313Packages.momepy
- python313Packages.markitdown
- python313Packages.mrsqm
- python313Packages.morecantile
- python313Packages.muscima
- python313Packages.narwhals
- python313Packages.nbsmoke
- python313Packages.msticpy
- python313Packages.neurokit2
- python313Packages.niaaml
- python313Packages.niaarm
- python313Packages.niaclass
- python313Packages.nianet
- python313Packages.nilearn
- python313Packages.obspy
- python313Packages.odc-geo
- python313Packages.odc-loader
- python313Packages.odc-stac
- python313Packages.ome-zarr
- python313Packages.ome-zarr-models
- python313Packages.omrdatasettools
- python313Packages.niworkflows
- python313Packages.optuna
- python313Packages.optuna-dashboard
- python313Packages.osmnx
- python313Packages.mmcv
- python313Packages.osmpythontools
- python313Packages.pandas-stubs
- python313Packages.pandas-flavor
- python313Packages.panel
- python313Packages.pandantic
- python313Packages.persim
- python313Packages.pgmpy
- python313Packages.pingouin
- python313Packages.pint-xarray
- python313Packages.pdfplumber
- python313Packages.plotly
- python313Packages.plotnine
- python313Packages.mmengine
- python313Packages.pmdarima
- python313Packages.ppscore
- python313Packages.pomegranate
- python313Packages.plopp
- python313Packages.pandera
- python313Packages.pyannote-metrics
- python313Packages.pybids
- python313Packages.pyannote-pipeline
- python313Packages.pydantic-zarr
- python313Packages.pygmt
- python313Packages.pydeprecate
- python313Packages.pyinterp
- python313Packages.pyiceberg
- python313Packages.pylette
- python313Packages.pyannote-audio
- python313Packages.pymoo
- python313Packages.pyproj
- python313Packages.pyreadstat
- python313Packages.pyseries
- python313Packages.pythreejs
- python313Packages.pytorch-bench
- python313Packages.pytorch-metric-learning
- python313Packages.pytorch-tabnet
- python313Packages.qcodes
- python313Packages.qcodes-contrib-drivers
- python313Packages.prophet
- python313Packages.qudida
- python313Packages.pykrige
- python313Packages.rioxarray
- python313Packages.ripser
- python313Packages.rio-tiler
- python313Packages.saiph
- python313Packages.recordlinkage
- python313Packages.sagemaker-mlflow
- python313Packages.reflex
- python313Packages.sciline
- python313Packages.scipp
- python313Packages.scikit-tda
- python313Packages.sasmodels
- python313Packages.scippnexus
- python313Packages.scippneutron
- python313Packages.scikit-survival
- python313Packages.silero-vad
- python313Packages.shap
- python313Packages.skops
- python313Packages.snorkel
- python313Packages.spacy-loggers
- python313Packages.spacy-lookups-data
- python313Packages.spacy-curated-transformers
- python313Packages.shiny
- python313Packages.spacy-transformers
- python313Packages.spatial-image
- python313Packages.speechbrain
- python313Packages.sqlframe
- python313Packages.spyder-kernels
- python313Packages.st-pages
- python313Packages.streamlit
- python313Packages.streamlit-avatar
- python313Packages.streamlit-card
- python313Packages.streamlit-echarts
- python313Packages.streamlit-folium
- python313Packages.streamlit-kpi-card
- python313Packages.streamlit-notify
- python313Packages.storage3
- python313Packages.supabase
- python313Packages.synergy
- python313Packages.tadasets
- python313Packages.tcia-utils
- python313Packages.templateflow
- python313Packages.supervision
- python313Packages.textnets
- python313Packages.spacy
- python313Packages.torch-audiomentations
- python313Packages.torch-pitch-shift
- python313Packages.torchaudio
- python313Packages.torchcrepe
- python313Packages.torchlibrosa
- python313Packages.trackers
- python313Packages.tinygrad
- python313Packages.traittypes
- python313Packages.translatehtml
- python313Packages.trectools
- python313Packages.tsfresh
- python313Packages.umap-learn
- python313Packages.troi
- python313Packages.vega
- python313Packages.vegafusion
- python313Packages.textacy
- python313Packages.vowpalwabbit
- python313Packages.wandb
- python313Packages.wktutils
- python313Packages.xarray
- python313Packages.xarray-dataclass
- python313Packages.xarray-dataclasses
- python313Packages.xarray-einstats
- python313Packages.xclim
- python313Packages.unstructured-inference
- python313Packages.whisperx
- python314Packages.altair
- python314Packages.apricot-select
- python313Packages.sphinx-gallery
- python314Packages.apache-beam
- python314Packages.arviz
- python314Packages.arviz-base
- python314Packages.arviz-plots
- python314Packages.amd-quark
- python314Packages.backtesting
- python314Packages.basemap
- python314Packages.async-geotiff
- python314Packages.argos-translate-files
- python314Packages.beat-this
- python314Packages.bayesian-optimization
- python314Packages.biosppy
- python314Packages.bokeh
- python314Packages.bqplot
- python314Packages.bqscales
- python314Packages.bumps
- python314Packages.captum
- python314Packages.argostranslate
- python314Packages.cartopy
- python314Packages.category-encoders
- python314Packages.cf-xarray
- python314Packages.catboost
- python314Packages.cltk
- python314Packages.cmdstanpy
- python314Packages.bsuite
- python314Packages.codecarbon
- python314Packages.compressai
- python314Packages.corner
- python314Packages.cyclebane
- python314Packages.cometx
- python314Packages.dash
- python314Packages.dash-bootstrap-components
- python314Packages.dash-bootstrap-templates
- python314Packages.dask-glm
- python314Packages.dask-ml
- python314Packages.datashader
- python314Packages.beetcamp
- python314Packages.dscribe
- python314Packages.encodec
- python314Packages.explorerscript
- python314Packages.extra-streamlit-components
- python314Packages.experiment-utilities
- python314Packages.fastcan
- python314Packages.fireworks-ai
- python314Packages.flowmc
- python314Packages.flyingsquid
- python314Packages.folium
- python314Packages.formulaic
- python314Packages.geoarrow-pyarrow
- python314Packages.geoarrow-rust-core
- python314Packages.geoarrow-rust-io
- python314Packages.geodatasets
- python314Packages.geopandas
- python314Packages.geoparquet
- python314Packages.google-cloud-bigquery
- python314Packages.google-cloud-datacatalog
- python314Packages.gpytorch
- python314Packages.grad-cam
- python314Packages.great-tables
- python314Packages.harlequin-bigquery
- python314Packages.holoviews
- python314Packages.hvplot
- python314Packages.igraph
- python314Packages.imagededup
- python314Packages.inequality
- python314Packages.intake
- python314Packages.iplotx
- python314Packages.ipydatagrid
- python314Packages.ipydatawidgets
- python314Packages.itables
- python314Packages.jaxopt
- python314Packages.fastai
- python314Packages.kmapper
- python314Packages.kotsu
- python314Packages.labelbox
- python314Packages.langchain-fireworks
- python314Packages.layoutparser
- python314Packages.leidenalg
- python314Packages.libpysal
- python314Packages.k-diffusion
- python314Packages.librosa
- python314Packages.lifelines
- python314Packages.lime
- python314Packages.livelossplot
- python314Packages.linearmodels
- python314Packages.mapclassify
- python314Packages.lm-eval
- python314Packages.markitdown
- python314Packages.mhcflurry
- python314Packages.mindsdb-evaluator
- python314Packages.mlflow
- python314Packages.mlrose
- python314Packages.mlxtend
- python314Packages.mlx-lm
- python314Packages.cnvkit
- python314Packages.momepy
- python314Packages.morecantile
- python314Packages.mrsqm
- python314Packages.msticpy
- python314Packages.muscima
- python314Packages.narwhals
- python314Packages.nbsmoke
- python314Packages.mmengine
- python314Packages.neurokit2
- python314Packages.niaaml
- python314Packages.niaarm
- python314Packages.niaclass
- python314Packages.nianet
- python314Packages.obspy
- python314Packages.odc-geo
- python314Packages.nilearn
- python314Packages.odc-loader
- python314Packages.mmcv
- python314Packages.ome-zarr-models
- python314Packages.omrdatasettools
- python314Packages.optuna
- python314Packages.optuna-dashboard
- python314Packages.odc-stac
- python314Packages.osmnx
- python314Packages.pandas-flavor
- python314Packages.osmpythontools
- python314Packages.pandas-stubs
- python314Packages.panel
- python314Packages.pdfplumber
- python314Packages.persim
- python314Packages.pgmpy
- python314Packages.niworkflows
- python314Packages.pingouin
- python314Packages.pint-xarray
- python314Packages.pandantic
- python314Packages.plotly
- python314Packages.pmdarima
- python314Packages.pomegranate
- python314Packages.plotnine
- python314Packages.plopp
- python314Packages.ppscore
- python314Packages.pyannote-metrics
- python314Packages.prophet
- python314Packages.pandera
- python314Packages.pydantic-zarr
- python314Packages.pybids
- python314Packages.pydeprecate
- python314Packages.pygmt
- python314Packages.pyinterp
- python314Packages.pyannote-pipeline
- python314Packages.pyannote-audio
- python314Packages.pylette
- python314Packages.pyiceberg
- python314Packages.pyproj
- python314Packages.pyreadstat
- python314Packages.pyseries
- python314Packages.pymoo
- python314Packages.pythreejs
- python314Packages.pytorch-metric-learning
- python314Packages.pytorch-tabnet
- python314Packages.qcodes
- python314Packages.pytorch-bench
- python314Packages.pykrige
- python314Packages.qudida
- python314Packages.qcodes-contrib-drivers
- python314Packages.rioxarray
- python314Packages.ripser
- python314Packages.sagemaker-mlflow
- python314Packages.rio-tiler
- python314Packages.saiph
- python314Packages.sasmodels
- python314Packages.scikit-survival
- python314Packages.sciline
- python314Packages.scipp
- python314Packages.scippneutron
- python314Packages.scippnexus
- python314Packages.recordlinkage
- python314Packages.shiny
- python314Packages.silero-vad
- python314Packages.shap
- python314Packages.reflex
- python314Packages.scikit-tda
- python314Packages.skops
- python314Packages.snorkel
- python314Packages.spacy
- python314Packages.spacy-loggers
- python314Packages.spacy-lookups-data
- python314Packages.spatial-image
- python314Packages.spacy-transformers
- python314Packages.speechbrain
- python314Packages.spacy-curated-transformers
- python314Packages.sqlframe
- python314Packages.spyder-kernels
- python314Packages.storage3
- streamlit (python314Packages.streamlit)
- python314Packages.streamlit-avatar
- python314Packages.streamlit-card
- python314Packages.streamlit-echarts
- python314Packages.streamlit-kpi-card
- python314Packages.st-pages
- python314Packages.streamlit-notify
- python314Packages.streamlit-folium
- sphinx-gallery (python314Packages.sphinx-gallery)
- python314Packages.synergy
- python314Packages.tadasets
- python314Packages.supervision
- python314Packages.templateflow
- python314Packages.tcia-utils
- python314Packages.supabase
- python314Packages.textnets
- python314Packages.textacy
- python314Packages.torchaudio
- python314Packages.torch-audiomentations
- python314Packages.torch-pitch-shift
- python314Packages.torchcrepe
- python314Packages.torchlibrosa
- python314Packages.traittypes
- python314Packages.translatehtml
- python314Packages.trectools
- python314Packages.tinygrad
- python314Packages.trackers
- python314Packages.umap-learn
- python314Packages.tsfresh
- python314Packages.vega
- python314Packages.troi
- python314Packages.unstructured-inference
- python314Packages.wandb
- python314Packages.vowpalwabbit
- python314Packages.xarray
- python314Packages.vegafusion
- python314Packages.xarray-dataclass
- python314Packages.xarray-einstats
- python314Packages.xarray-dataclasses
- python314Packages.xclim
- python314Packages.wktutils
- redlist
- whisperx (python314Packages.whisperx)
- sptk
- tocpdf
- theharvester
- whisper-ctranslate2
- quark-engine
- unstructured-api
- ramalama

  ✅ 34 packages built:

- python313Packages.dedupe
- python313Packages.hdbscan
- python313Packages.imbalanced-learn
- python313Packages.lightgbm
- python313Packages.onnxmltools
- python313Packages.opentsne
- python313Packages.pyldavis
- python313Packages.pynndescent
- python313Packages.pysbd
- python313Packages.quantile-forest
- python313Packages.quantulum3
- python313Packages.scalib
- python313Packages.scikit-learn
- python313Packages.seqeval
- python313Packages.sklearn-compat
- python313Packages.sklearn2pmml
- python313Packages.skl2onnx
- python314Packages.dedupe
- python314Packages.hdbscan
- python314Packages.imbalanced-learn
- python314Packages.lightgbm
- python314Packages.opentsne
- python314Packages.onnxmltools
- python314Packages.pyldavis
- python314Packages.pynndescent
- python314Packages.pysbd
- python314Packages.quantile-forest
- python314Packages.quantulum3
- python314Packages.scalib
- python314Packages.scikit-learn
- python314Packages.seqeval
- python314Packages.sklearn-compat
- python314Packages.sklearn2pmml
- python314Packages.skl2onnx

---

Error logs: `aarch64-darwin`

python313Packages.category-encoders
<pre>SUBFAILED(encoder_name=&#x27;QuantileEncoder&#x27;) tests/test_encoders.py::TestEncoders::test_ignored_columns_are_untouched - AssertionError: False is not true
SUBFAILED(encoder_name=&#x27;HelmertEncoder&#x27;) tests/test_encoders.py::TestEncoders::test_ignored_columns_are_untouched - AssertionError: False is not true
SUBFAILED(encoder_name=&#x27;PolynomialEncoder&#x27;) tests/test_encoders.py::TestEncoders::test_ignored_columns_are_untouched - AssertionError: False is not true
SUBFAILED(encoder_name=&#x27;BinaryEncoder&#x27;) tests/test_encoders.py::TestEncoders::test_ignored_columns_are_untouched - AssertionError: False is not true
SUBFAILED(encoder_name=&#x27;OneHotEncoder&#x27;) tests/test_encoders.py::TestEncoders::test_ignored_columns_are_untouched - AssertionError: False is not true
SUBFAILED(encoder_name=&#x27;OrdinalEncoder&#x27;) tests/test_encoders.py::TestEncoders::test_ignored_columns_are_untouched - AssertionError: False is not true
SUBFAILED(encoder_name=&#x27;WOEEncoder&#x27;) tests/test_encoders.py::TestEncoders::test_ignored_columns_are_untouched - AssertionError: False is not true
SUBFAILED(encoder_name=&#x27;JamesSteinEncoder&#x27;) tests/test_encoders.py::TestEncoders::test_ignored_columns_are_untouched - AssertionError: False is not true
SUBFAILED(encoder_name=&#x27;HashingEncoder&#x27;) tests/test_encoders.py::TestEncoders::test_ignored_columns_are_untouched - AssertionError: False is not true
SUBFAILED(encoder_name=&#x27;GrayEncoder&#x27;) tests/test_encoders.py::TestEncoders::test_ignored_columns_are_untouched - AssertionError: False is not true
SUBFAILED(encoder_name=&#x27;CountEncoder&#x27;) tests/test_encoders.py::TestEncoders::test_ignored_columns_are_untouched - AssertionError: False is not true
SUBFAILED(encoder_name=&#x27;SummaryEncoder&#x27;) tests/test_encoders.py::TestEncoders::test_ignored_columns_are_untouched - AssertionError: False is not true
SUBFAILED(encoder_name=&#x27;CatBoostEncoder&#x27;) tests/test_encoders.py::TestEncoders::test_ignored_columns_are_untouched - AssertionError: False is not true
SUBFAILED(encoder_name=&#x27;GLMMEncoder&#x27;) tests/test_encoders.py::TestEncoders::test_ignored_columns_are_untouched - AssertionError: False is not true
SUBFAILED(encoder_name=&#x27;SumEncoder&#x27;) tests/test_encoders.py::TestEncoders::test_ignored_columns_are_untouched - AssertionError: False is not true
SUBFAILED(encoder_name=&#x27;LeaveOneOutEncoder&#x27;) tests/test_encoders.py::TestEncoders::test_ignored_columns_are_untouched - AssertionError: False is not true
SUBFAILED(encoder_name=&#x27;BaseNEncoder&#x27;) tests/test_encoders.py::TestEncoders::test_ignored_columns_are_untouched - AssertionError: False is not true
SUBFAILED(encoder_name=&#x27;CatBoostEncoder&#x27;) tests/test_encoders.py::TestEncoders::test_missing_values - AssertionError: DataFrame.iloc[:, 0] (column name=&quot;0&quot;) are different
FAILED tests/test_rankhot.py::TestRankHotEncoder::test_unknown_value - AssertionError
========== 24 failed, 204 passed, 2 skipped, 35543 warnings in 15.24s ==========</pre>

python313Packages.fastcan
<pre>Beam Search: 3/5, Best Beam: 1, Beam SSC: 2.99977
Beam Search: 4/5, Best Beam: 1, Beam SSC: 3.99961
Beam Search: 5/5, Best Beam: 1, Beam SSC: 4.99941
=============================== warnings summary ===============================
fastcan/narx/tests/test_narx.py::test_narx_is_sklearn_estimator
  /nix/store/6fry9yi3pw4rckf506i1pwq3x6v7zk8n-python3.13-scikit-learn-1.8.0/lib/python3.13/site-packages/sklearn/utils/estimator_checks.py:875: SkipTestWarning: Skipping check check_sample_weights_pandas_series for NARX because it raised SkipTest: pandas is not installed: not testing for input of type pandas.Series to class weight.
    warnings.warn(

fastcan/narx/tests/test_narx.py::test_narx_is_sklearn_estimator
  /nix/store/6fry9yi3pw4rckf506i1pwq3x6v7zk8n-python3.13-scikit-learn-1.8.0/lib/python3.13/site-packages/sklearn/utils/estimator_checks.py:875: SkipTestWarning: Skipping check check_regressor_data_not_an_array for NARX because it raised SkipTest: pandas is not installed: not checking estimators for pandas objects.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED fastcan/tests/test_fastcan.py::test_indices_include_exclude[1] - ValueError: ndarray is not Fortran contiguous
FAILED fastcan/tests/test_fastcan.py::test_indices_include_exclude[2] - ValueError: ndarray is not Fortran contiguous
FAILED fastcan/tests/test_fastcan.py::test_ssc_consistent_with_cca - ValueError: ndarray is not Fortran contiguous
FAILED fastcan/tests/test_fastcan.py::test_h_eta_consistency[1] - ValueError: ndarray is not Fortran contiguous
FAILED fastcan/tests/test_fastcan.py::test_h_eta_consistency[2] - ValueError: ndarray is not Fortran contiguous
=================== 5 failed, 46 passed, 2 warnings in 8.48s ===================</pre>

python313Packages.kotsu
<pre>                    &quot;test_result&quot;: &quot;result_2&quot;,
                },
            ]
        )

        assert patched_run_validation_model.call_count == 2
&gt;       pd.testing.assert_frame_equal(out_df, results_df)
E       AssertionError: Attributes of DataFrame.iloc[:, 0] (column name=&quot;validation_id&quot;) are different
E
E       Attribute &quot;dtype&quot; are different
E       [left]:  object
E       [right]: &lt;StringDtype(storage=&#x27;python&#x27;, na_value=nan)&gt;

tests/test_run.py:181: AssertionError
=========================== short test summary info ============================
FAILED tests/test_run.py::test_form_results - AssertionError: Attributes of DataFrame.iloc[:, 0] (column name=&quot;validation...
FAILED tests/test_run.py::test_force_rerun[None] - AssertionError: Attributes of DataFrame.iloc[:, 0] (column name=&quot;validation...
FAILED tests/test_run.py::test_force_rerun[force_rerun1] - AssertionError: Attributes of DataFrame.iloc[:, 0] (column name=&quot;validation...
FAILED tests/test_run.py::test_force_rerun[all] - AssertionError: Attributes of DataFrame.iloc[:, 0] (column name=&quot;validation...
========================= 4 failed, 28 passed in 1.41s =========================</pre>

python313Packages.mrsqm
<pre>Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/fd4hnaw314b7fqr3wd55dknk73d7jkgx-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/src/mrsqm/strie.cpp&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
substituteStream() in derivation python3.13-mrsqm-4: ERROR: pattern setup_requires=\[\&#x27;pytest-runner\&#x27;\]\, doesn&#x27;t match anything in file &#x27;setup.py&#x27;</pre>

python313Packages.ppscore
<pre>_________________________________ test_matrix __________________________________

    def test_matrix():
        df = pd.read_csv(&quot;examples/titanic.csv&quot;)
        df = df[[&quot;Age&quot;, &quot;Survived&quot;]]
&gt;       df[&quot;Age_datetime&quot;] = pd.to_datetime(df[&quot;Age&quot;], infer_datetime_format=True)
                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       TypeError: to_datetime() got an unexpected keyword argument &#x27;infer_datetime_format&#x27;

tests/test_calculation.py:297: TypeError
=============================== warnings summary ===============================
tests/test_calculation.py: 84 warnings
  /nix/store/s5s1grmifajhrfnkj2n1csi2g73hkr7w-python3.13-ppscore-1.3.1/lib/python3.13/site-packages/ppscore/calculation.py:206: Pandas4Warning: is_categorical_dtype is deprecated and will be removed in a future version. Use isinstance(dtype, pd.CategoricalDtype) instead
    or is_categorical_dtype(series)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_calculation.py::test__determine_case_and_prepare_df - TypeError: to_datetime() got an unexpected keyword argument &#x27;infer_datetime...
FAILED tests/test_calculation.py::test_matrix - TypeError: to_datetime() got an unexpected keyword argument &#x27;infer_datetime...
=================== 2 failed, 5 passed, 84 warnings in 1.29s ===================</pre>

python313Packages.vowpalwabbit
<pre>   47 |       if (!option.one_of().empty()) { m_ret_val = fmt::format(&quot;{}&quot;, fmt::join(option.one_of(), &quot;, &quot;)); }
      |                                                                          ^~~~
/nix/var/nix/builds/nix-16683-2319650043/vowpalwabbit-9.10.0/vowpalwabbit/config/src/cli_help_formatter.cc:122:81: error: no member named &#x27;join&#x27; in namespace &#x27;fmt&#x27;
  122 |       if (option.default_value_supplied()) { m_ret_val = fmt::format(&quot;{}&quot;, fmt::join(option.default_value(), &quot;, &quot;)); }
      |                                                                                 ^~~~
6 errors generated.
/nix/var/nix/builds/nix-16683-2319650043/vowpalwabbit-9.10.0/vowpalwabbit/config/src/options_cli.cc:469:47: error: no member named &#x27;join&#x27; in namespace &#x27;fmt&#x27;
  469 |         message += fmt::format(&quot;\t{}\n&quot;, fmt::join(group, &quot;, &quot;));
      |                                               ^~~~
make[3]: *** [vowpalwabbit/config/CMakeFiles/vw_config.dir/build.make:79: vowpalwabbit/config/CMakeFiles/vw_config.dir/src/cli_help_formatter.cc.o] Error 1
make[3]: *** Waiting for unfinished jobs....
1 error generated.
make[3]: *** [vowpalwabbit/config/CMakeFiles/vw_config.dir/build.make:135: vowpalwabbit/config/CMakeFiles/vw_config.dir/src/options_cli.cc.o] Error 1
make[2]: *** [CMakeFiles/Makefile2:935: vowpalwabbit/config/CMakeFiles/vw_config.dir/all] Error 2
make[2]: *** Waiting for unfinished jobs....
[  5%] Linking CXX static library libvw_io.a
[  5%] Built target vw_io
make[1]: *** [CMakeFiles/Makefile2:1275: python/CMakeFiles/pylibvw.dir/rule] Error 2
make: *** [Makefile:404: pylibvw] Error 2
error: command &#x27;/nix/store/b7mz2qy890w9nhnkr3iqv6nb6vfiaprk-python3.13-cmake-4.1.2/bin/cmake&#x27; failed with exit code 2</pre>

python314Packages.category-encoders
<pre>checking for references to /nix/var/nix/builds/nix-16683-2319650044/ in /nix/store/ch2vx4r7yh8kpqskvsy28i9xk89j3nph-python3.14-category-encoders-2.9.0...
patching script interpreter paths in /nix/store/ch2vx4r7yh8kpqskvsy28i9xk89j3nph-python3.14-category-encoders-2.9.0
stripping (with command strip and flags -S) in  /nix/store/ch2vx4r7yh8kpqskvsy28i9xk89j3nph-python3.14-category-encoders-2.9.0/lib
checking for references to /nix/var/nix/builds/nix-16683-2319650044/ in /nix/store/kv0p488w206a9xlgk9pqaj7z300dq5l8-python3.14-category-encoders-2.9.0-dist...
patching script interpreter paths in /nix/store/kv0p488w206a9xlgk9pqaj7z300dq5l8-python3.14-category-encoders-2.9.0-dist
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
Check whether the following modules can be imported: category_encoders
Assertion failed: (trampoline_handle), function ffi_trampoline_table_alloc_block_invoke, file closures.c, line 258.
/nix/store/kf4ff38vxl5g8970q94sb0l36hm9g4jf-python-imports-check-hook.sh/nix-support/setup-hook: line 6: 49072 Abort trap: 6              ( cd &quot;$pythonImportsCheckOutput&quot; &amp;&amp; /nix/store/llk2h8rxqzv7zh53bi413ffibjrxskxw-python3-3.14.6/bin/python3.14 -c &#x27;import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))&#x27; ${pythonImportsCheck[*]} )</pre>

python314Packages.fastcan
<pre>checking for references to /nix/var/nix/builds/nix-16683-2319650046/ in /nix/store/7r5rj7s1qfwvvzp769vxfgqqcz863xqx-python3.14-fastcan-0.5.0...
patching script interpreter paths in /nix/store/7r5rj7s1qfwvvzp769vxfgqqcz863xqx-python3.14-fastcan-0.5.0
stripping (with command strip and flags -S) in  /nix/store/7r5rj7s1qfwvvzp769vxfgqqcz863xqx-python3.14-fastcan-0.5.0/lib
checking for references to /nix/var/nix/builds/nix-16683-2319650046/ in /nix/store/j22d0w7hvx7jq09fc41chxx1zhy43mzj-python3.14-fastcan-0.5.0-dist...
patching script interpreter paths in /nix/store/j22d0w7hvx7jq09fc41chxx1zhy43mzj-python3.14-fastcan-0.5.0-dist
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
Check whether the following modules can be imported: fastcan
Assertion failed: (trampoline_handle), function ffi_trampoline_table_alloc_block_invoke, file closures.c, line 258.
/nix/store/kf4ff38vxl5g8970q94sb0l36hm9g4jf-python-imports-check-hook.sh/nix-support/setup-hook: line 6: 50109 Abort trap: 6              ( cd &quot;$pythonImportsCheckOutput&quot; &amp;&amp; /nix/store/llk2h8rxqzv7zh53bi413ffibjrxskxw-python3-3.14.6/bin/python3.14 -c &#x27;import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))&#x27; ${pythonImportsCheck[*]} )</pre>

python314Packages.kotsu
<pre>checking for references to /nix/var/nix/builds/nix-16683-2319650049/ in /nix/store/p4z9wv5ka7d7byhccy0q65dqnnm7clcx-python3.14-kotsu-0.4.0...
patching script interpreter paths in /nix/store/p4z9wv5ka7d7byhccy0q65dqnnm7clcx-python3.14-kotsu-0.4.0
stripping (with command strip and flags -S) in  /nix/store/p4z9wv5ka7d7byhccy0q65dqnnm7clcx-python3.14-kotsu-0.4.0/lib
checking for references to /nix/var/nix/builds/nix-16683-2319650049/ in /nix/store/drbzwf5yppl88kzl72s2sifsfbfj0y7a-python3.14-kotsu-0.4.0-dist...
patching script interpreter paths in /nix/store/drbzwf5yppl88kzl72s2sifsfbfj0y7a-python3.14-kotsu-0.4.0-dist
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
Check whether the following modules can be imported: kotsu
Assertion failed: (trampoline_handle), function ffi_trampoline_table_alloc_block_invoke, file closures.c, line 258.
/nix/store/kf4ff38vxl5g8970q94sb0l36hm9g4jf-python-imports-check-hook.sh/nix-support/setup-hook: line 6: 50489 Abort trap: 6              ( cd &quot;$pythonImportsCheckOutput&quot; &amp;&amp; /nix/store/llk2h8rxqzv7zh53bi413ffibjrxskxw-python3-3.14.6/bin/python3.14 -c &#x27;import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))&#x27; ${pythonImportsCheck[*]} )</pre>

python314Packages.mrsqm
<pre>Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/fd4hnaw314b7fqr3wd55dknk73d7jkgx-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/src/mrsqm/strie.cpp&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
substituteStream() in derivation python3.14-mrsqm-4: ERROR: pattern setup_requires=\[\&#x27;pytest-runner\&#x27;\]\, doesn&#x27;t match anything in file &#x27;setup.py&#x27;</pre>

python314Packages.ppscore
<pre>checking for references to /nix/var/nix/builds/nix-16683-2319650061/ in /nix/store/1ksnwh3z1k4p8d2zjvyxx1nxpw3q0idj-python3.14-ppscore-1.3.1...
patching script interpreter paths in /nix/store/1ksnwh3z1k4p8d2zjvyxx1nxpw3q0idj-python3.14-ppscore-1.3.1
stripping (with command strip and flags -S) in  /nix/store/1ksnwh3z1k4p8d2zjvyxx1nxpw3q0idj-python3.14-ppscore-1.3.1/lib
checking for references to /nix/var/nix/builds/nix-16683-2319650061/ in /nix/store/fl96z7k5ga48l4pv6jdjq2vd44ds2lk8-python3.14-ppscore-1.3.1-dist...
patching script interpreter paths in /nix/store/fl96z7k5ga48l4pv6jdjq2vd44ds2lk8-python3.14-ppscore-1.3.1-dist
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
Check whether the following modules can be imported: ppscore
Assertion failed: (trampoline_handle), function ffi_trampoline_table_alloc_block_invoke, file closures.c, line 258.
/nix/store/kf4ff38vxl5g8970q94sb0l36hm9g4jf-python-imports-check-hook.sh/nix-support/setup-hook: line 6: 55719 Abort trap: 6              ( cd &quot;$pythonImportsCheckOutput&quot; &amp;&amp; /nix/store/llk2h8rxqzv7zh53bi413ffibjrxskxw-python3-3.14.6/bin/python3.14 -c &#x27;import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))&#x27; ${pythonImportsCheck[*]} )</pre>

python314Packages.vowpalwabbit
<pre>   47 |       if (!option.one_of().empty()) { m_ret_val = fmt::format(&quot;{}&quot;, fmt::join(option.one_of(), &quot;, &quot;)); }
      |                                                                          ^~~~
/nix/var/nix/builds/nix-16683-2319650066/vowpalwabbit-9.10.0/vowpalwabbit/config/src/cli_help_formatter.cc:122:81: error: no member named &#x27;join&#x27; in namespace &#x27;fmt&#x27;
  122 |       if (option.default_value_supplied()) { m_ret_val = fmt::format(&quot;{}&quot;, fmt::join(option.default_value(), &quot;, &quot;)); }
      |                                                                                 ^~~~
/nix/var/nix/builds/nix-16683-2319650066/vowpalwabbit-9.10.0/vowpalwabbit/config/src/options_cli.cc:469:47: error: no member named &#x27;join&#x27; in namespace &#x27;fmt&#x27;
  469 |         message += fmt::format(&quot;\t{}\n&quot;, fmt::join(group, &quot;, &quot;));
      |                                               ^~~~
6 errors generated.
make[3]: *** [vowpalwabbit/config/CMakeFiles/vw_config.dir/build.make:79: vowpalwabbit/config/CMakeFiles/vw_config.dir/src/cli_help_formatter.cc.o] Error 1
make[3]: *** Waiting for unfinished jobs....
1 error generated.
make[3]: *** [vowpalwabbit/config/CMakeFiles/vw_config.dir/build.make:135: vowpalwabbit/config/CMakeFiles/vw_config.dir/src/options_cli.cc.o] Error 1
make[2]: *** [CMakeFiles/Makefile2:935: vowpalwabbit/config/CMakeFiles/vw_config.dir/all] Error 2
make[2]: *** Waiting for unfinished jobs....
[  5%] Linking CXX static library libvw_io.a
[  5%] Built target vw_io
make[1]: *** [CMakeFiles/Makefile2:1275: python/CMakeFiles/pylibvw.dir/rule] Error 2
make: *** [Makefile:404: pylibvw] Error 2
error: command &#x27;/nix/store/aq1wv404vz90s5mwmbqwm77pd91w17ms-python3.14-cmake-4.1.2/bin/cmake&#x27; failed with exit code 2</pre>
