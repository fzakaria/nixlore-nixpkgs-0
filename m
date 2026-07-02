From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.bottleneck: migrate to pyproject
Date: Thu, 02 Jul 2026 12:30:46 +0000
Message-ID: <528833.c4865692485@nixpkgs.nixlore.dev>
In-Reply-To: <528833@nixpkgs.nixlore.dev>
References: <528833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528833#issuecomment-4865692485
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 528833`
Commit: `6874b4a20df56ed9268db249144ded5f6d75aefc`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- checkov
- python314Packages.mlcroissant

  :x: 19 packages failed to build:

- python313Packages.arviz
- python313Packages.arviz-plots
- python313Packages.ax-platform
- python313Packages.bambi
- python313Packages.corner
- python313Packages.lerobot
- python313Packages.nutpie
- python313Packages.odc-geo
- python313Packages.odc-loader
- python313Packages.odc-stac
- python313Packages.pyinterp
- python313Packages.pymc
- python313Packages.skrl
- python314Packages.ax-platform
- python314Packages.odc-geo
- python314Packages.odc-loader
- python314Packages.odc-stac
- python314Packages.opensfm
- python314Packages.pyinterp

  :white_check_mark: 306 packages built:

- aider-chat-full
- aider-chat-with-help
- alpaca
- apkleaks
- contact
- convertx
- crewai (python313Packages.crewai)
- cve-bin-tool
- das
- deeptools
- flatten-references-graph
- heretic (python313Packages.heretic-llm)
- hp2p
- jadx
- libretranslate (python313Packages.libretranslate)
- mapproxy
- markitdown-mcp
- meshtastic
- multiqc
- napari
- newelle
- ome_zarr (python313Packages.ome-zarr)
- overturemaps
- prowler
- py3dtiles (python313Packages.py3dtiles)
- pyspread
- python313Packages.amd-quark
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.arviz-base
- python313Packages.async-geotiff
- python313Packages.basemap
- python313Packages.bottleneck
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
- python313Packages.compressai
- python313Packages.dash
- python313Packages.dash-bootstrap-components
- python313Packages.dash-bootstrap-templates
- python313Packages.datashader
- python313Packages.dm-sonnet
- python313Packages.energyflow
- python313Packages.experiment-utilities
- python313Packages.explorerscript
- python313Packages.fastai
- python313Packages.folium
- python313Packages.geoarrow-pyarrow
- python313Packages.geoarrow-rust-core
- python313Packages.geoarrow-rust-io
- python313Packages.geodatasets
- python313Packages.geopandas
- python313Packages.geoparquet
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
- python313Packages.layoutparser
- python313Packages.leidenalg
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
- python313Packages.momepy
- python313Packages.morecantile
- python313Packages.msticpy
- python313Packages.multiscale-spatial-image
- python313Packages.napari
- python313Packages.neurokit2
- python313Packages.niaarm
- python313Packages.numbagg
- python313Packages.ome-zarr-models
- python313Packages.opensfm
- python313Packages.optuna
- python313Packages.optuna-dashboard
- python313Packages.osmnx
- python313Packages.osmpythontools
- python313Packages.pandantic
- python313Packages.pandas-stubs
- python313Packages.pandera
- python313Packages.pdfplumber
- python313Packages.pint-xarray
- python313Packages.plopp
- python313Packages.plotly
- python313Packages.plotnine
- python313Packages.prophet
- python313Packages.pyannote-audio
- python313Packages.pyannote-pipeline
- python313Packages.pydantic-zarr
- python313Packages.pygmt
- python313Packages.pymoo
- python313Packages.pyproj
- python313Packages.pythreejs
- python313Packages.pytorch-bench
- python313Packages.qcodes
- python313Packages.qcodes-contrib-drivers
- python313Packages.recordlinkage
- python313Packages.reflex
- python313Packages.rio-tiler
- python313Packages.rioxarray
- python313Packages.sasmodels
- python313Packages.scikit-tda
- python313Packages.scipp
- python313Packages.shimmy
- python313Packages.skytemple-dtef
- python313Packages.skytemple-files
- python313Packages.skytemple-ssb-debugger
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-loggers
- python313Packages.spacy-lookups-data
- python313Packages.spacy-transformers
- python313Packages.spatial-image
- spyder (python313Packages.spyder)
- python313Packages.spyder-kernels
- python313Packages.streamlit-folium
- python313Packages.synergy
- python313Packages.tcia-utils
- python313Packages.tensorflow-datasets
- python313Packages.textacy
- python313Packages.textnets
- python313Packages.traittypes
- python313Packages.translatehtml
- python313Packages.unstructured-inference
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
- python314Packages.amd-quark
- python314Packages.arviz
- python314Packages.arviz-base
- python314Packages.arviz-plots
- python314Packages.async-geotiff
- python314Packages.basemap
- python314Packages.bottleneck
- python314Packages.bqplot
- python314Packages.bqscales
- python314Packages.bsuite
- python314Packages.bumps
- python314Packages.cartopy
- python314Packages.catboost
- python314Packages.cf-xarray
- python314Packages.cmdstanpy
- python314Packages.codecarbon
- python314Packages.compressai
- python314Packages.corner
- python314Packages.crewai
- python314Packages.dash
- python314Packages.dash-bootstrap-components
- python314Packages.dash-bootstrap-templates
- python314Packages.datashader
- python314Packages.experiment-utilities
- python314Packages.explorerscript
- python314Packages.folium
- python314Packages.geoarrow-pyarrow
- python314Packages.geoarrow-rust-core
- python314Packages.geoarrow-rust-io
- python314Packages.geodatasets
- python314Packages.geopandas
- python314Packages.geoparquet
- python314Packages.heretic-llm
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
- python314Packages.layoutparser
- python314Packages.leidenalg
- python314Packages.libpysal
- python314Packages.lida
- python314Packages.linearmodels
- python314Packages.mapclassify
- python314Packages.markitdown
- python314Packages.meshtastic
- python314Packages.momepy
- python314Packages.morecantile
- python314Packages.msticpy
- python314Packages.multiscale-spatial-image
- python314Packages.napari
- python314Packages.neurokit2
- python314Packages.niaarm
- python314Packages.numbagg
- python314Packages.ome-zarr-models
- python314Packages.optuna
- python314Packages.optuna-dashboard
- python314Packages.osmnx
- python314Packages.osmpythontools
- python314Packages.pandantic
- python314Packages.pandas-stubs
- python314Packages.pandera
- python314Packages.pdfplumber
- python314Packages.pint-xarray
- python314Packages.plopp
- python314Packages.plotly
- python314Packages.plotnine
- python314Packages.prophet
- python314Packages.py3dtiles
- python314Packages.pyannote-audio
- python314Packages.pyannote-pipeline
- python314Packages.pydantic-zarr
- python314Packages.pygmt
- python314Packages.pymoo
- python314Packages.pyproj
- python314Packages.pythreejs
- python314Packages.pytorch-bench
- python314Packages.qcodes
- python314Packages.qcodes-contrib-drivers
- python314Packages.recordlinkage
- python314Packages.reflex
- python314Packages.rio-tiler
- python314Packages.rioxarray
- python314Packages.sasmodels
- python314Packages.scikit-tda
- python314Packages.scipp
- python314Packages.skytemple-dtef
- python314Packages.skytemple-files
- python314Packages.skytemple-ssb-debugger
- python314Packages.spacy-loggers
- python314Packages.spatial-image
- python314Packages.spyder
- python314Packages.spyder-kernels
- python314Packages.streamlit-folium
- python314Packages.synergy
- python314Packages.tcia-utils
- python314Packages.traittypes
- python314Packages.unstructured-inference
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
- sasview
- skytemple
- sptk
- strictdoc
- supercell-wx
- theharvester
- tocpdf
- tts
- unstructured-api
- whisper-ctranslate2

---

Error logs: `x86_64-linux`

python313Packages.arviz-plots
<pre>    |   File &quot;/nix/store/n637575n7zkds6a53ah7j095x5mapc57-python3.13-hypothesis-6.151.10/lib/python3.13/site-packages/hypothesis/core.py&quot;, line 1041, in test
    |     raise DeadlineExceeded(
    |         datetime.timedelta(seconds=runtime), self.settings.deadline
    |     )
    | hypothesis.errors.DeadlineExceeded: Test took 6812.57ms, which exceeds the deadline of 5000.00ms. If you expect test cases to take this long, you can use @settings(deadline=...) to either set a higher deadline, or to disable it with deadline=None.
    +------------------------------------
============================= slowest 10 durations =============================
78.45s call     tests/test_hypothesis_plots.py::test_plot_trace_dist
51.14s call     tests/test_hypothesis_plots.py::test_plot_ppc_dist_pit
32.81s call     tests/test_hypothesis_plots.py::test_plot_pair
29.57s call     tests/test_hypothesis_plots.py::test_plot_rank_dist
27.01s call     tests/test_hypothesis_plots.py::test_plot_psense
26.36s call     tests/test_hypothesis_plots.py::test_plot_rank
25.83s call     tests/test_hypothesis_plots.py::test_plot_dgof_dist
16.05s call     tests/test_hypothesis_plots.py::test_plot_psense_quantities
12.41s call     tests/test_plots.py::TestPlots::test_plot_psense_dist[plotly]
12.20s call     tests/test_hypothesis_plots.py::test_plot_ppc_censored
=========================== short test summary info ============================
FAILED tests/test_hypothesis_plots.py::test_plot_trace_dist - DeadlineExceeded(&#x27;Test took 6812.57ms, which exceeds the deadline of 5000.00ms. If you expect test cases to take this long, you can use @settings(deadline=...) to either set a higher deadline, or to disable it with deadline=None.&#x27;) [single exception in FlakyFailure]
============ 1 failed, 741 passed, 4 skipped in 1220.24s (0:20:20) =============</pre>

python313Packages.ax-platform
<pre>ax/storage/sqa_store/tests/test_skip_runners_and_metrics.py::SkipRunnersAndMetricsTest::test_load_without_skip_raises_json_decode_error
  /build/source/ax/storage/sqa_store/load.py:406: SAWarning: TypeDecorator JSONEncodedText() will not produce a cache key because the ``cache_ok`` attribute is not set to True.  This can have significant performance implications including some performance degradations in comparison to prior SQLAlchemy versions.  Set this attribute to True if this type object&#x27;s state is safe to use in a cache key, or False to disable this warning. (Background on this warning at: https://sqlalche.me/e/20/cprf)
    .one_or_none()

ax/utils/stats/tests/test_math_utils.py::RelativizeTest::test_relativize_with_covariance
  /build/source/ax/utils/stats/math_utils.py:115: RuntimeWarning: invalid value encountered in sqrt
    return (r_hat, np.sqrt(var))

ax/utils/testing/tests/test_mock.py::TestMock::test_optimize_with_nsgaii_mocks
  /nix/store/q1vnnj3gkb2c7h8dsjzkg5c1b9gdh6kc-python3.13-botorch-0.17.2/lib/python3.13/site-packages/botorch/acquisition/analytic.py:343: NumericsWarning: ExpectedImprovement has known numerical issues that lead to suboptimal optimization performance. It is strongly recommended to simply replace

  	 ExpectedImprovement 	 --&gt; 	 LogExpectedImprovement

  instead, which fixes the issues and has the same API. See https://arxiv.org/abs/2310.20708 for details.
    legacy_ei_numerics_warning(legacy_name=type(self).__name__)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED ax/adapter/tests/test_random_adapter.py::RandomAdapterTest::test_deduplicate - TimeoutError: Test took longer than 120 seconds. To see a profiler output, set `TestCase.PROFILE_TESTS` to `True`. To specify a reason for a long running test, utilize the @ax_long_test decorator. If your test is long because it&#x27;s doing modeling, please use the @mock_botorch_optimize decorator and see if that helps.
== 1 failed, 1913 passed, 163 deselected, 1778 warnings in 1962.19s (0:32:42) ==</pre>

python313Packages.lerobot
<pre>    assert list(saved_image.getdata()) == list(image_pil.getdata())

tests/datasets/test_image_writer.py::test_save_image_pil
tests/datasets/test_image_writer.py::test_save_image_pil
  /build/source/tests/datasets/test_image_writer.py:221: DeprecationWarning: Image.Image.getdata is deprecated and will be removed in Pillow 14 (2027-10-15). Use get_flattened_data instead.
    assert list(saved_image.getdata()) == list(image_pil.getdata())

tests/datasets/test_image_writer.py::test_save_image_pil_multiprocessing
tests/datasets/test_image_writer.py::test_save_image_pil_multiprocessing
  /build/source/tests/datasets/test_image_writer.py:235: DeprecationWarning: Image.Image.getdata is deprecated and will be removed in Pillow 14 (2027-10-15). Use get_flattened_data instead.
    assert list(saved_image.getdata()) == list(image_pil.getdata())

tests/utils/test_replay_buffer.py: 14 warnings
  /nix/store/qka02nb0ap95n73l9cb1djl342n3sbf5-python3.13-torch-2.12.0/lib/python3.13/site-packages/torch/jit/_script.py:365: DeprecationWarning: `torch.jit.script_method` is deprecated. Please switch to `torch.compile` or `torch.export`.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/datasets/test_streaming_video_encoder.py::TestStreamingVideoEncoder::test_video_duration_matches_frame_count - assert 88 == 90
= 1 failed, 1245 passed, 181 skipped, 156 deselected, 38 warnings in 1485.27s (0:24:45) =</pre>

python313Packages.odc-geo
<pre>&gt;       assert p1 == pytest.approx((-44.50301336231415, 109.39806656168265))
E       assert (-44.50390625...9510520947505) == approx((-44.5...65 ± 1.1e-04))
E
E         comparison failed. Mismatched elements: 2 / 2:
E         Max absolute difference: 0.0029613522076061827
E         Max relative difference: 2.7070244157045618e-05
E         Index | Obtained           | Expected
E         0     | -44.50390625       | -44.50301336231415 ± 4.5e-05
E         1     | 109.39510520947505 | 109.39806656168265 ± 1.1e-04

tests/test_gcp.py:95: AssertionError
=============================== warnings summary ===============================
tests/test_geom.py::test_gen_test_image_xy
  /build/source/odc/geo/testutils.py:129: RuntimeWarning: invalid value encountered in cast
    return a.astype(ii.dtype)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_gcp.py::test_gcp_geobox_basics - assert (-44.50390625...9510520947505) == approx((-44.5...65 ± 1.1e-04))
= 1 failed, 674 passed, 12 skipped, 85 deselected, 1 xfailed, 1 warning in 26.48s =</pre>

python313Packages.pyinterp
<pre>  File &quot;/nix/store/w5z53d4hhsma77740fphicamjbdh6l83-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/w5z53d4hhsma77740fphicamjbdh6l83-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/82l1g388gwxwbyw0b0y3j8mhvmkhmaxc-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/main.py&quot;, line 396 in pytest_runtestloop
  File &quot;/nix/store/w5z53d4hhsma77740fphicamjbdh6l83-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/w5z53d4hhsma77740fphicamjbdh6l83-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/w5z53d4hhsma77740fphicamjbdh6l83-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/82l1g388gwxwbyw0b0y3j8mhvmkhmaxc-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/main.py&quot;, line 372 in _main
  File &quot;/nix/store/82l1g388gwxwbyw0b0y3j8mhvmkhmaxc-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/main.py&quot;, line 318 in wrap_session
  File &quot;/nix/store/82l1g388gwxwbyw0b0y3j8mhvmkhmaxc-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/main.py&quot;, line 365 in pytest_cmdline_main
  File &quot;/nix/store/w5z53d4hhsma77740fphicamjbdh6l83-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/w5z53d4hhsma77740fphicamjbdh6l83-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/w5z53d4hhsma77740fphicamjbdh6l83-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/82l1g388gwxwbyw0b0y3j8mhvmkhmaxc-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 199 in main
  File &quot;/nix/store/82l1g388gwxwbyw0b0y3j8mhvmkhmaxc-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 223 in console_main
  File &quot;/nix/store/82l1g388gwxwbyw0b0y3j8mhvmkhmaxc-python3.13-pytest-9.0.3/lib/python3.13/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._pcg64, numpy.random._generator, numpy.random._mt19937, numpy.random._philox, numpy.random._sfc64, numpy.random.mtrand, pandas._libs.tslibs.ccalendar, pandas._libs.tslibs.np_datetime, pandas._libs.tslibs.dtypes, pandas._libs.tslibs.base, pandas._libs.tslibs.nattype, pandas._libs.tslibs.timezones, pandas._libs.tslibs.fields, pandas._libs.tslibs.timedeltas, pandas._libs.tslibs.tzconversion, pandas._libs.tslibs.timestamps, pandas._libs.properties, pandas._libs.tslibs.offsets, pandas._libs.tslibs.strptime, pandas._libs.tslibs.parsing, pandas._libs.tslibs.conversion, pandas._libs.tslibs.period, pandas._libs.tslibs.vectorized, pandas._libs.ops_dispatch, pandas._libs.missing, pandas._libs.hashtable, pandas._libs.algos, pandas._libs.interval, pandas._libs.lib, pandas._libs.ops, pandas._libs.hashing, pandas._libs.arrays, pandas._libs.tslib, pandas._libs.sparse, pandas._libs.internals, pandas._libs.indexing, pandas._libs.index, pandas._libs.writers, pandas._libs.join, pandas._libs.window.aggregations, pandas._libs.window.indexers, pandas._libs.reshape, pandas._libs.groupby, pandas._libs.json, pandas._libs.parsers, pandas._libs.testing, yaml._yaml (total: 52)
/nix/store/zl0ikw7byybvzczn24kqc5cryj2idbbc-pytest-check-hook/nix-support/setup-hook: line 23:  1161 Aborted                    /nix/store/l9k0anq0z7zz81zcwy035jfwap9ga6rl-python3-3.13.13/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

python313Packages.skrl
<pre>INTERNALERROR&gt;     ~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
INTERNALERROR&gt;   File &quot;/nix/store/82l1g388gwxwbyw0b0y3j8mhvmkhmaxc-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/_code/code.py&quot;, line 1063, in repr_traceback_entry
INTERNALERROR&gt;     source = self._getentrysource(entry)
INTERNALERROR&gt;   File &quot;/nix/store/82l1g388gwxwbyw0b0y3j8mhvmkhmaxc-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/_code/code.py&quot;, line 901, in _getentrysource
INTERNALERROR&gt;     source = entry.getsource(self.astcache)
INTERNALERROR&gt;   File &quot;/nix/store/82l1g388gwxwbyw0b0y3j8mhvmkhmaxc-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/_code/code.py&quot;, line 299, in getsource
INTERNALERROR&gt;     astnode, _, end = getstatementrange_ast(
INTERNALERROR&gt;                       ~~~~~~~~~~~~~~~~~~~~~^
INTERNALERROR&gt;         self.lineno, source, astnode=astnode
INTERNALERROR&gt;         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
INTERNALERROR&gt;     )
INTERNALERROR&gt;     ^
INTERNALERROR&gt;   File &quot;/nix/store/82l1g388gwxwbyw0b0y3j8mhvmkhmaxc-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/_code/source.py&quot;, line 191, in getstatementrange_ast
INTERNALERROR&gt;     astnode = ast.parse(content, &quot;source&quot;, &quot;exec&quot;)
INTERNALERROR&gt;   File &quot;/nix/store/l9k0anq0z7zz81zcwy035jfwap9ga6rl-python3-3.13.13/lib/python3.13/ast.py&quot;, line 50, in parse
INTERNALERROR&gt;     return compile(source, filename, mode, flags,
INTERNALERROR&gt;                    _feature_version=feature_version, optimize=optimize)
INTERNALERROR&gt; MemoryError

==== 12 failed, 10 passed, 39 deselected, 30 warnings in 935.28s (0:15:35) =====</pre>

python314Packages.ax-platform
<pre>ax/storage/sqa_store/tests/test_skip_runners_and_metrics.py::SkipRunnersAndMetricsTest::test_load_without_skip_raises_json_decode_error
  /build/source/ax/storage/sqa_store/load.py:406: SAWarning: TypeDecorator JSONEncodedText() will not produce a cache key because the ``cache_ok`` attribute is not set to True.  This can have significant performance implications including some performance degradations in comparison to prior SQLAlchemy versions.  Set this attribute to True if this type object&#x27;s state is safe to use in a cache key, or False to disable this warning. (Background on this warning at: https://sqlalche.me/e/20/cprf)
    .one_or_none()

ax/utils/stats/tests/test_math_utils.py::RelativizeTest::test_relativize_with_covariance
  /build/source/ax/utils/stats/math_utils.py:115: RuntimeWarning: invalid value encountered in sqrt
    return (r_hat, np.sqrt(var))

ax/utils/testing/tests/test_mock.py::TestMock::test_optimize_with_nsgaii_mocks
  /nix/store/vp6wnqsxzvb84yvyg9fksn1fq16av97l-python3.14-botorch-0.17.2/lib/python3.14/site-packages/botorch/acquisition/analytic.py:343: NumericsWarning: ExpectedImprovement has known numerical issues that lead to suboptimal optimization performance. It is strongly recommended to simply replace

  	 ExpectedImprovement 	 --&gt; 	 LogExpectedImprovement

  instead, which fixes the issues and has the same API. See https://arxiv.org/abs/2310.20708 for details.
    legacy_ei_numerics_warning(legacy_name=type(self).__name__)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED ax/adapter/tests/test_random_adapter.py::RandomAdapterTest::test_deduplicate - TimeoutError: Test took longer than 120 seconds. To see a profiler output, set `TestCase.PROFILE_TESTS` to `True`. To specify a reason for a long running test, utilize the @ax_long_test decorator. If your test is long because it&#x27;s doing modeling, please use the @mock_botorch_optimize decorator and see if that helps.
== 1 failed, 1913 passed, 163 deselected, 1789 warnings in 1895.67s (0:31:35) ==</pre>

python314Packages.odc-geo
<pre>&gt;       assert p1 == pytest.approx((-44.50301336231415, 109.39806656168265))
E       assert (-44.50390625...9510520947505) == approx((-44.5...65 ± 1.1e-04))
E
E         comparison failed. Mismatched elements: 2 / 2:
E         Max absolute difference: 0.0029613522076061827
E         Max relative difference: 2.7070244157045618e-05
E         Index | Obtained           | Expected
E         0     | -44.50390625       | -44.50301336231415 ± 4.5e-05
E         1     | 109.39510520947505 | 109.39806656168265 ± 1.1e-04

tests/test_gcp.py:95: AssertionError
=============================== warnings summary ===============================
tests/test_geom.py::test_gen_test_image_xy
  /build/source/odc/geo/testutils.py:129: RuntimeWarning: invalid value encountered in cast
    return a.astype(ii.dtype)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_gcp.py::test_gcp_geobox_basics - assert (-44.50390625...9510520947505) == approx((-44.5...65 ± 1.1e-04))
= 1 failed, 674 passed, 12 skipped, 85 deselected, 1 xfailed, 1 warning in 55.13s =</pre>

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
=========== 2 failed, 250 passed, 1 deselected in 221.72s (0:03:41) ============</pre>

python314Packages.pyinterp
<pre>  File &quot;/nix/store/k6m417715jy8s5qxlslz56hghywb4gpv-python3.14-pytest-9.0.3/lib/python3.14/site-packages/_pytest/config/__init__.py&quot;, line 223 in console_main
  File &quot;/nix/store/k6m417715jy8s5qxlslz56hghywb4gpv-python3.14-pytest-9.0.3/lib/python3.14/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Current thread&#x27;s C stack trace (most recent call first):
  Binary file &quot;/nix/store/fk8c5cqd0npblqv1mcd8swhkcbng84qr-python3-3.14.4/lib/libpython3.14.so.1.0&quot;, at _Py_DumpStack+0x46 [0x7ffff7c2a946]
  Binary file &quot;/nix/store/fk8c5cqd0npblqv1mcd8swhkcbng84qr-python3-3.14.4/lib/libpython3.14.so.1.0&quot;, at +0x3a349c [0x7ffff7c4a49c]
  Binary file &quot;/nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib/libc.so.6&quot;, at +0x42790 [0x7ffff75b4790]
  Binary file &quot;/nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib/libc.so.6&quot;, at +0x9fdcc [0x7ffff7611dcc]
  Binary file &quot;/nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib/libc.so.6&quot;, at gsignal+0x1e [0x7ffff75b465e]
  Binary file &quot;/nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib/libc.so.6&quot;, at abort+0x26 [0x7ffff759b350]
  Binary file &quot;/nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib/libc.so.6&quot;, at +0x2a3c8 [0x7ffff759c3c8]
  Binary file &quot;/nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib/libc.so.6&quot;, at +0xaaa15 [0x7ffff761ca15]
  Binary file &quot;/nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib/libc.so.6&quot;, at +0xb0056 [0x7ffff7622056]
  Binary file &quot;/nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib/libc.so.6&quot;, at +0x9dbfd [0x7ffff760fbfd]
  Binary file &quot;/nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib/libc.so.6&quot;, at +0x12563c [0x7ffff769763c]

Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._pcg64, numpy.random._generator, numpy.random._mt19937, numpy.random._philox, numpy.random._sfc64, numpy.random.mtrand, pandas._libs.tslibs.ccalendar, pandas._libs.tslibs.np_datetime, pandas._libs.tslibs.dtypes, pandas._libs.tslibs.base, pandas._libs.tslibs.nattype, pandas._libs.tslibs.timezones, pandas._libs.tslibs.fields, pandas._libs.tslibs.timedeltas, pandas._libs.tslibs.tzconversion, pandas._libs.tslibs.timestamps, pandas._libs.properties, pandas._libs.tslibs.offsets, pandas._libs.tslibs.strptime, pandas._libs.tslibs.parsing, pandas._libs.tslibs.conversion, pandas._libs.tslibs.period, pandas._libs.tslibs.vectorized, pandas._libs.ops_dispatch, pandas._libs.missing, pandas._libs.hashtable, pandas._libs.algos, pandas._libs.interval, pandas._libs.lib, pandas._libs.ops, pandas._libs.hashing, pandas._libs.arrays, pandas._libs.tslib, pandas._libs.sparse, pandas._libs.internals, pandas._libs.indexing, pandas._libs.index, pandas._libs.writers, pandas._libs.join, pandas._libs.window.aggregations, pandas._libs.window.indexers, pandas._libs.reshape, pandas._libs.groupby, pandas._libs.json, pandas._libs.parsers, pandas._libs.testing, yaml._yaml (total: 52)
/nix/store/f17bp3si4m4fzvl4rrxxqqvpg8l1vysf-pytest-check-hook/nix-support/setup-hook: line 23:  1161 Aborted                    /nix/store/fk8c5cqd0npblqv1mcd8swhkcbng84qr-python3-3.14.4/bin/python3.14 &quot;${flagsArray[@]}&quot;</pre>
