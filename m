From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyspark: 4.1.1 -> 4.1.2
Date: Tue, 02 Jun 2026 08:14:55 +0000
Message-ID: <526864.c4600112076@nixpkgs.nixlore.dev>
In-Reply-To: <526864@nixpkgs.nixlore.dev>
References: <526864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526864#issuecomment-4600112076
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 526864`
Commit: `489a12ebc86d08e8f3c66ca48bc1cb7835dd4ab0`

---
### `aarch64-darwin`

  :x: 12 packages failed to build:

- python313Packages.ax-platform
- python313Packages.cartopy
- python313Packages.gradio
- python313Packages.plopp
- python313Packages.smolagents
- python314Packages.cartopy
- python314Packages.gradio
- python314Packages.plopp
- python314Packages.pyinterp
- python314Packages.smolagents
- rembg
- sasview

  :white_check_mark: 345 packages built:

- aider-chat-with-browser
- apkleaks
- checkov
- cve-bin-tool
- das
- deeptools
- exegol
- flatten-references-graph
- heretic (python313Packages.heretic-llm)
- jadx
- libretranslate (python313Packages.libretranslate)
- mapproxy
- marimo (python313Packages.marimo)
- markitdown-mcp
- mlflow-server
- multiqc
- ome_zarr (python313Packages.ome-zarr)
- overturemaps
- prowler
- python313Packages.altair
- python313Packages.amd-quark
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.arviz
- python313Packages.arviz-base
- python313Packages.arviz-plots
- python313Packages.async-geotiff
- python313Packages.backtesting
- python313Packages.basemap
- python313Packages.bokeh
- python313Packages.bqplot
- python313Packages.bqscales
- python313Packages.bsuite
- python313Packages.bumps
- python313Packages.catboost
- python313Packages.cf-xarray
- python313Packages.cltk
- python313Packages.cmdstanpy
- python313Packages.codecarbon
- python313Packages.coiled
- python313Packages.cometx
- python313Packages.compressai
- python313Packages.corner
- python313Packages.dash
- python313Packages.dash-bootstrap-components
- python313Packages.dash-bootstrap-templates
- python313Packages.datashader
- python313Packages.energyflow
- python313Packages.experiment-utilities
- python313Packages.explorerscript
- python313Packages.extra-streamlit-components
- python313Packages.fastai
- python313Packages.folium
- python313Packages.formulaic
- python313Packages.geoarrow-pyarrow
- python313Packages.geoarrow-rust-core
- python313Packages.geoarrow-rust-io
- python313Packages.geodatasets
- python313Packages.geopandas
- python313Packages.geoparquet
- python313Packages.great-tables
- python313Packages.holoviews
- python313Packages.hvplot
- python313Packages.igraph
- python313Packages.inequality
- python313Packages.intake
- python313Packages.iplotx
- python313Packages.ipydatagrid
- python313Packages.ipydatawidgets
- python313Packages.itables
- python313Packages.jupysql
- python313Packages.k-diffusion
- python313Packages.kmapper
- python313Packages.labelbox
- python313Packages.layoutparser
- python313Packages.leidenalg
- python313Packages.libpysal
- python313Packages.lifelines
- python313Packages.linearmodels
- python313Packages.livelossplot
- python313Packages.llama-cloud
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-core
- python313Packages.llama-index-embeddings-google-genai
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
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.mapclassify
- python313Packages.markitdown
- python313Packages.mlcroissant
- python313Packages.mlflow
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.momepy
- python313Packages.morecantile
- python313Packages.msticpy
- python313Packages.narwhals
- python313Packages.nbsmoke
- python313Packages.neurokit2
- python313Packages.niaarm
- python313Packages.niworkflows
- python313Packages.odc-geo
- python313Packages.odc-loader
- python313Packages.odc-stac
- python313Packages.ome-zarr-models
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
- python313Packages.plotly
- python313Packages.plotnine
- python313Packages.prophet
- python313Packages.pyannote-audio
- python313Packages.pyannote-pipeline
- python313Packages.pybids
- python313Packages.pydantic-zarr
- python313Packages.pygmt
- python313Packages.pyiceberg
- python313Packages.pyinterp
- python313Packages.pymoo
- python313Packages.pyproj
- python313Packages.pyreadstat
- python313Packages.pyspark
- python313Packages.pythreejs
- python313Packages.pytorch-bench
- python313Packages.qcodes
- python313Packages.qcodes-contrib-drivers
- python313Packages.reflex
- python313Packages.rio-tiler
- python313Packages.rioxarray
- python313Packages.sasmodels
- python313Packages.scikit-tda
- python313Packages.scipp
- python313Packages.shiny
- python313Packages.skops
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-loggers
- python313Packages.spacy-lookups-data
- python313Packages.spacy-transformers
- python313Packages.spatial-image
- python313Packages.spyder-kernels
- python313Packages.sqlframe
- python313Packages.st-pages
- python313Packages.storage3
- streamlit (python313Packages.streamlit)
- python313Packages.streamlit-avatar
- python313Packages.streamlit-card
- python313Packages.streamlit-echarts
- python313Packages.streamlit-folium
- python313Packages.streamlit-kpi-card
- python313Packages.streamlit-notify
- python313Packages.supabase
- python313Packages.synergy
- python313Packages.tcia-utils
- python313Packages.templateflow
- python313Packages.textacy
- python313Packages.textnets
- python313Packages.torchtune
- python313Packages.traittypes
- python313Packages.translatehtml
- python313Packages.unstructured-inference
- python313Packages.vega
- python313Packages.vegafusion
- python313Packages.viser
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
- python314Packages.catboost
- python314Packages.cf-xarray
- python314Packages.cmdstanpy
- python314Packages.codecarbon
- python314Packages.coiled
- python314Packages.cometx
- python314Packages.compressai
- python314Packages.corner
- python314Packages.dash
- python314Packages.dash-bootstrap-components
- python314Packages.dash-bootstrap-templates
- python314Packages.datashader
- python314Packages.experiment-utilities
- python314Packages.explorerscript
- python314Packages.extra-streamlit-components
- python314Packages.folium
- python314Packages.formulaic
- python314Packages.geoarrow-pyarrow
- python314Packages.geoarrow-rust-core
- python314Packages.geoarrow-rust-io
- python314Packages.geodatasets
- python314Packages.geopandas
- python314Packages.geoparquet
- python314Packages.great-tables
- python314Packages.heretic-llm
- python314Packages.holoviews
- python314Packages.hvplot
- python314Packages.igraph
- python314Packages.inequality
- python314Packages.intake
- python314Packages.iplotx
- python314Packages.ipydatagrid
- python314Packages.ipydatawidgets
- python314Packages.itables
- python314Packages.jupysql
- python314Packages.k-diffusion
- python314Packages.kmapper
- python314Packages.labelbox
- python314Packages.layoutparser
- python314Packages.leidenalg
- python314Packages.libpysal
- python314Packages.lifelines
- python314Packages.linearmodels
- python314Packages.livelossplot
- python314Packages.mapclassify
- python314Packages.marimo
- python314Packages.markitdown
- python314Packages.mlcroissant
- python314Packages.mlflow
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.momepy
- python314Packages.morecantile
- python314Packages.msticpy
- python314Packages.narwhals
- python314Packages.nbsmoke
- python314Packages.neurokit2
- python314Packages.niaarm
- python314Packages.niworkflows
- python314Packages.odc-geo
- python314Packages.odc-loader
- python314Packages.odc-stac
- python314Packages.ome-zarr-models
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
- python314Packages.plotly
- python314Packages.plotnine
- python314Packages.prophet
- python314Packages.pyannote-audio
- python314Packages.pyannote-pipeline
- python314Packages.pybids
- python314Packages.pydantic-zarr
- python314Packages.pygmt
- python314Packages.pymoo
- python314Packages.pyproj
- python314Packages.pyreadstat
- python314Packages.pyspark
- python314Packages.pythreejs
- python314Packages.pytorch-bench
- python314Packages.qcodes
- python314Packages.qcodes-contrib-drivers
- python314Packages.reflex
- python314Packages.rio-tiler
- python314Packages.rioxarray
- python314Packages.sasmodels
- python314Packages.scikit-tda
- python314Packages.scipp
- python314Packages.shiny
- python314Packages.skops
- python314Packages.spacy-loggers
- python314Packages.spatial-image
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
- python314Packages.unstructured-inference
- python314Packages.vega
- python314Packages.vegafusion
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
- sptk
- theharvester
- tocpdf
- tts
- unstructured-api
- whisper-ctranslate2

---

Error logs: `aarch64-darwin`

python313Packages.ax-platform
<pre>ax/storage/sqa_store/tests/test_skip_runners_and_metrics.py::SkipRunnersAndMetricsTest::test_load_without_skip_raises_json_decode_error
  /nix/var/nix/b/1j0jbaahv5mryj9baj0awwyn88/source/ax/storage/sqa_store/load.py:406: SAWarning: TypeDecorator JSONEncodedText() will not produce a cache key because the ``cache_ok`` attribute is not set to True.  This can have significant performance implications including some performance degradations in comparison to prior SQLAlchemy versions.  Set this attribute to True if this type object&#x27;s state is safe to use in a cache key, or False to disable this warning. (Background on this warning at: https://sqlalche.me/e/20/cprf)
    .one_or_none()

ax/utils/stats/tests/test_math_utils.py::RelativizeTest::test_relativize_with_covariance
  /nix/var/nix/b/1j0jbaahv5mryj9baj0awwyn88/source/ax/utils/stats/math_utils.py:115: RuntimeWarning: invalid value encountered in sqrt
    return (r_hat, np.sqrt(var))

ax/utils/testing/tests/test_mock.py::TestMock::test_optimize_with_nsgaii_mocks
  /nix/store/llc1k8x7q6fc3rzcsj76haaq989xajf6-python3.13-botorch-0.17.2/lib/python3.13/site-packages/botorch/acquisition/analytic.py:343: NumericsWarning: ExpectedImprovement has known numerical issues that lead to suboptimal optimization performance. It is strongly recommended to simply replace

  	 ExpectedImprovement 	 --&gt; 	 LogExpectedImprovement

  instead, which fixes the issues and has the same API. See https://arxiv.org/abs/2310.20708 for details.
    legacy_ei_numerics_warning(legacy_name=type(self).__name__)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED ax/service/tests/test_interactive_loop.py::TestInteractiveLoop::test_candidate_pregeneration_errors_raised - TypeError: reduce() of empty iterable with no initial value
== 1 failed, 1913 passed, 163 deselected, 1779 warnings in 635.94s (0:10:35) ===</pre>

python313Packages.cartopy
<pre>FAILED tests/mpl/test_axes.py::test_geoaxes_no_subslice - Failed: Error: Image files did not match.
FAILED tests/mpl/test_axes.py::test_geoaxes_set_boundary_clipping - Failed: Error: Image files did not match.
FAILED tests/mpl/test_contour.py::test_plot_after_contour_doesnt_shrink[contour] - AssertionError:
FAILED tests/mpl/test_gridliner.py::test_gridliner_labels_zoom - assert [&lt;cartopy.mpl...fd735b0&gt;, ...] == [&lt;cartopy.mpl...fd735b0&gt;, ...]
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
FAILED tests/test_polygon.py::TestMisc::test_tiny_point_between_boundary_points - AssertionError: Got area 85832.84573973983, expecting ~81336
FAILED tests/test_vector_transform.py::Test_vector_scalar_to_grid::test_with_transform - AssertionError:
= 39 failed, 625 passed, 7 skipped, 219 deselected, 2 xfailed, 34 warnings in 10.97s =</pre>

python313Packages.gradio
<pre>  /nix/var/nix/b/0p414pyis5k10rpzrx552x9ljk/source/test/test_mcp.py:286: PytestUnknownMarkWarning: Unknown pytest.mark.serial - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.serial

test/test_mcp.py:346
  /nix/var/nix/b/0p414pyis5k10rpzrx552x9ljk/source/test/test_mcp.py:346: PytestUnknownMarkWarning: Unknown pytest.mark.serial - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.serial

test/test_mcp.py:392
  /nix/var/nix/b/0p414pyis5k10rpzrx552x9ljk/source/test/test_mcp.py:392: PytestUnknownMarkWarning: Unknown pytest.mark.serial - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.serial

test/test_theme_sharing.py:420
  /nix/var/nix/b/0p414pyis5k10rpzrx552x9ljk/source/test/test_theme_sharing.py:420: PytestUnknownMarkWarning: Unknown pytest.mark.serial - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.serial

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/components/test_plot.py::TestPlot::test_static - ModuleNotFoundError: No module named &#x27;matplotlib&#x27;
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
========== 1 failed, 202 passed, 236 deselected, 13 warnings in 5.69s ==========</pre>

python314Packages.cartopy
<pre>FAILED tests/mpl/test_axes.py::test_geoaxes_no_subslice - Failed: Error: Image files did not match.
FAILED tests/mpl/test_axes.py::test_geoaxes_set_boundary_clipping - Failed: Error: Image files did not match.
FAILED tests/mpl/test_contour.py::test_plot_after_contour_doesnt_shrink[contour] - AssertionError:
FAILED tests/mpl/test_gridliner.py::test_gridliner_labels_zoom - assert [&lt;cartopy.mpl...23365f0&gt;, ...] == [&lt;cartopy.mpl...23365f0&gt;, ...]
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
FAILED tests/test_polygon.py::TestMisc::test_tiny_point_between_boundary_points - AssertionError: Got area 85832.84573973983, expecting ~81336
FAILED tests/test_vector_transform.py::Test_vector_scalar_to_grid::test_with_transform - AssertionError:
= 39 failed, 625 passed, 7 skipped, 219 deselected, 2 xfailed, 34 warnings in 12.36s =</pre>

python314Packages.gradio
<pre>  /nix/var/nix/b/3l11cm3m0wsk6vd1wyvxc0qdq4/source/test/test_mcp.py:286: PytestUnknownMarkWarning: Unknown pytest.mark.serial - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.serial

test/test_mcp.py:346
  /nix/var/nix/b/3l11cm3m0wsk6vd1wyvxc0qdq4/source/test/test_mcp.py:346: PytestUnknownMarkWarning: Unknown pytest.mark.serial - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.serial

test/test_mcp.py:392
  /nix/var/nix/b/3l11cm3m0wsk6vd1wyvxc0qdq4/source/test/test_mcp.py:392: PytestUnknownMarkWarning: Unknown pytest.mark.serial - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.serial

test/test_theme_sharing.py:420
  /nix/var/nix/b/3l11cm3m0wsk6vd1wyvxc0qdq4/source/test/test_theme_sharing.py:420: PytestUnknownMarkWarning: Unknown pytest.mark.serial - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.serial

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/components/test_plot.py::TestPlot::test_static - ModuleNotFoundError: No module named &#x27;matplotlib&#x27;
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
========== 1 failed, 202 passed, 236 deselected, 13 warnings in 5.46s ==========</pre>

python314Packages.pyinterp
<pre>Check whether the following modules can be imported: pyinterp pyinterp.geohash
pythonImportsCheckPhase completed in 14 minutes 58 seconds
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_bounding_box\)\ and\ not\ \(test_geohash\)\ and\ not\ \(test_encoding\)\ and\ not\ \(test_neighbors\)\ and\ not\ \(test_quadrivariate\)
============================= test session starts ==============================
platform darwin -- Python 3.14.4, pytest-9.0.3, pluggy-1.6.0
rootdir: /nix/var/nix/b/4g0b1l07fcy79vhx392b2brpbf/source
configfile: pytest.ini
collecting ...
collecting 3 items
collected 213 items / 14 deselected / 199 selected

build/lib.macosx-14.0-arm64-cpython-314/pyinterp/tests/core/test_axis.py . [  0%]
..                                                                       [  1%]
build/lib.macosx-14.0-arm64-cpython-314/pyinterp/tests/core/test_binning.py . [  2%]
........                                                                 [  6%]
build/lib.macosx-14.0-arm64-cpython-314/pyinterp/tests/core/test_bivariate.py . [  6%]
./nix/store/qk23jn8xsncnnd5vp0fq64lc5w9dqhra-pytest-check-hook/nix-support/setup-hook: line 23: 71720 Trace/BPT trap: 5          /nix/store/aqilljq85wr5srwy6a9qj0q6qzgb72kn-python3-3.14.4/bin/python3.14 &quot;${flagsArray[@]}&quot;</pre>
