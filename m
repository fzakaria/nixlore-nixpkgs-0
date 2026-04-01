From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xyzservices: 2025.11.0 -> 2026.3.0
Date: Wed, 01 Apr 2026 16:10:56 +0000
Message-ID: <505702.c4171188241@nixpkgs.nixlore.dev>
In-Reply-To: <505702@nixpkgs.nixlore.dev>
References: <505702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505702#issuecomment-4171188241
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 505702`
Commit: [`31771fcec3f8669c8845e2c6b098779ab55c5daa`](https://github.com/NixOS/nixpkgs/commit/31771fcec3f8669c8845e2c6b098779ab55c5daa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/31771fcec3f8669c8845e2c6b098779ab55c5daa..pull/505702/head))
Merge: [`9c7361352c213c2d04e7b2920fca70d1c3b89fdd`](https://github.com/NixOS/nixpkgs/commit/9c7361352c213c2d04e7b2920fca70d1c3b89fdd)

Logs: https://github.com/autra/nixpkgs-review-gha/actions/runs/23852169604

---
### `x86_64-linux`

  :x: 18 packages failed to build:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- python313Packages.arviz-plots
- python313Packages.arviz-plots.dist
- python313Packages.bambi
- python313Packages.bambi.dist
- python313Packages.momepy
- python313Packages.momepy.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python314Packages.arviz-plots
- python314Packages.arviz-plots.dist
- python314Packages.momepy
- python314Packages.momepy.dist
- python314Packages.pandera
- python314Packages.pandera.dist

  :white_check_mark: 229 packages built:

- alpaca
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- newelle
- overturemaps
- overturemaps.dist
- pyspread
- pyspread.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.argostranslate
- python313Packages.argostranslate.dist
- python313Packages.arviz
- python313Packages.arviz.dist
- python313Packages.backtesting
- python313Packages.backtesting.dist
- python313Packages.bokeh
- python313Packages.bokeh.dist
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.cltk
- python313Packages.cltk.dist
- python313Packages.coiled
- python313Packages.coiled.dist
- python313Packages.corner
- python313Packages.corner.dist
- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.folium
- python313Packages.folium.dist
- python313Packages.geoarrow-pyarrow
- python313Packages.geoarrow-pyarrow.dist
- python313Packages.geodatasets
- python313Packages.geodatasets.dist
- python313Packages.geopandas
- python313Packages.geopandas.dist
- python313Packages.geoparquet
- python313Packages.geoparquet.dist
- python313Packages.holoviews
- python313Packages.holoviews.dist
- python313Packages.hvplot
- python313Packages.hvplot.dist
- python313Packages.inequality
- python313Packages.inequality.dist
- python313Packages.intake
- python313Packages.intake.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.kokoro
- python313Packages.kokoro.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.libpysal
- python313Packages.libpysal.dist
- python313Packages.lida
- python313Packages.lida.dist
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
- python313Packages.msticpy
- python313Packages.msticpy.dist
- python313Packages.nbsmoke
- python313Packages.nbsmoke.dist
- python313Packages.nutpie
- python313Packages.nutpie.dist
- python313Packages.odc-geo
- python313Packages.odc-geo.dist
- python313Packages.odc-loader
- python313Packages.odc-loader.dist
- python313Packages.odc-stac
- python313Packages.odc-stac.dist
- python313Packages.osmnx
- python313Packages.osmnx.dist
- python313Packages.panel
- python313Packages.panel.dist
- python313Packages.plotnine
- python313Packages.plotnine.dist
- python313Packages.pymc
- python313Packages.pymc.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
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
- python313Packages.streamlit-folium
- python313Packages.streamlit-folium.dist
- python313Packages.textacy
- python313Packages.textacy.dist
- python313Packages.textnets
- python313Packages.textnets.dist
- python313Packages.translatehtml
- python313Packages.translatehtml.dist
- python313Packages.vmas
- python313Packages.vmas.dist
- python313Packages.wandb
- python313Packages.wandb.dist
- python313Packages.wktutils
- python313Packages.wktutils.dist
- python313Packages.xyzservices
- python313Packages.xyzservices.dist
- python314Packages.backtesting
- python314Packages.backtesting.dist
- python314Packages.bokeh
- python314Packages.bokeh.dist
- python314Packages.bsuite
- python314Packages.bsuite.dist
- python314Packages.coiled
- python314Packages.coiled.dist
- python314Packages.folium
- python314Packages.folium.dist
- python314Packages.geoarrow-pyarrow
- python314Packages.geoarrow-pyarrow.dist
- python314Packages.geodatasets
- python314Packages.geodatasets.dist
- python314Packages.geopandas
- python314Packages.geopandas.dist
- python314Packages.geoparquet
- python314Packages.geoparquet.dist
- python314Packages.holoviews
- python314Packages.holoviews.dist
- python314Packages.hvplot
- python314Packages.hvplot.dist
- python314Packages.inequality
- python314Packages.inequality.dist
- python314Packages.intake
- python314Packages.intake.dist
- python314Packages.k-diffusion
- python314Packages.k-diffusion.dist
- python314Packages.libpysal
- python314Packages.libpysal.dist
- python314Packages.lida
- python314Packages.lida.dist
- python314Packages.livelossplot
- python314Packages.livelossplot.dist
- python314Packages.mapclassify
- python314Packages.mapclassify.dist
- python314Packages.msticpy
- python314Packages.msticpy.dist
- python314Packages.nbsmoke
- python314Packages.nbsmoke.dist
- python314Packages.odc-geo
- python314Packages.odc-geo.dist
- python314Packages.odc-loader
- python314Packages.odc-loader.dist
- python314Packages.odc-stac
- python314Packages.odc-stac.dist
- python314Packages.osmnx
- python314Packages.osmnx.dist
- python314Packages.panel
- python314Packages.panel.dist
- python314Packages.plotnine
- python314Packages.plotnine.dist
- python314Packages.spacy-loggers
- python314Packages.spacy-loggers.dist
- python314Packages.streamlit-folium
- python314Packages.streamlit-folium.dist
- python314Packages.wandb
- python314Packages.wandb.dist
- python314Packages.wktutils
- python314Packages.wktutils.dist
- python314Packages.xyzservices
- python314Packages.xyzservices.dist
- supercell-wx
- tts
- tts.dist

---

Error logs: `x86_64-linux`

aider-chat-full
<pre>
        model = Model(&quot;gpt-4-32k&quot;)
&gt;       self.assertEqual(model.info[&quot;max_input_tokens&quot;], 32 * 1024)
                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       KeyError: &#x27;max_input_tokens&#x27;

tests/basic/test_models.py:47: KeyError
----------------------------- Captured stdout call -----------------------------
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))
=========================== short test summary info ============================
FAILED tests/basic/test_commands.py::TestCommands::test_cmd_read_only_with_image_file - AssertionError: 0 != 1
FAILED tests/basic/test_commands.py::TestCommands::test_cmd_tokens_output - AssertionError: False is not true
FAILED tests/basic/test_models.py::TestModels::test_max_context_tokens - KeyError: &#x27;max_input_tokens&#x27;
===== 3 failed, 460 passed, 1 skipped, 11 deselected in 360.32s (0:06:00) ======</pre>

aider-chat-with-help
<pre>
        model = Model(&quot;gpt-4-32k&quot;)
&gt;       self.assertEqual(model.info[&quot;max_input_tokens&quot;], 32 * 1024)
                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       KeyError: &#x27;max_input_tokens&#x27;

tests/basic/test_models.py:47: KeyError
----------------------------- Captured stdout call -----------------------------
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))
=========================== short test summary info ============================
FAILED tests/basic/test_commands.py::TestCommands::test_cmd_read_only_with_image_file - AssertionError: 0 != 1
FAILED tests/basic/test_commands.py::TestCommands::test_cmd_tokens_output - AssertionError: False is not true
FAILED tests/basic/test_models.py::TestModels::test_max_context_tokens - KeyError: &#x27;max_input_tokens&#x27;
===== 3 failed, 460 passed, 1 skipped, 11 deselected in 704.46s (0:11:44) ======</pre>

python313Packages.arviz-plots
<pre>    |   File &quot;/nix/store/gsjra57zica8ccmvk585hbqrzlh1q35y-python3.13-hypothesis-6.150.2/lib/python3.13/site-packages/hypothesis/core.py&quot;, line 1041, in test
    |     raise DeadlineExceeded(
    |         datetime.timedelta(seconds=runtime), self.settings.deadline
    |     )
    | hypothesis.errors.DeadlineExceeded: Test took 8453.14ms, which exceeds the deadline of 3000.00ms. If you expect test cases to take this long, you can use @settings(deadline=...) to either set a higher deadline, or to disable it with deadline=None.
    +------------------------------------
============================= slowest 10 durations =============================
86.43s call     tests/test_hypothesis_plots.py::test_plot_dgof_dist
49.47s call     tests/test_hypothesis_plots.py::test_plot_trace_dist
38.16s call     tests/test_hypothesis_plots.py::test_plot_pair
33.74s call     tests/test_hypothesis_plots.py::test_plot_rank_dist
31.65s call     tests/test_hypothesis_plots.py::test_plot_dgof
28.39s call     tests/test_hypothesis_plots.py::test_plot_rank
20.92s call     tests/test_hypothesis_plots.py::test_plot_psense
14.43s call     tests/test_hypothesis_plots.py::test_plot_ecdf_pit
10.58s call     tests/test_hypothesis_plots.py::test_plot_psense_quantities
10.12s call     tests/test_hypothesis_plots.py::test_plot_ridge
=========================== short test summary info ============================
FAILED tests/test_hypothesis_plots.py::test_plot_dgof_dist - DeadlineExceeded(&#x27;Test took 8453.14ms, which exceeds the deadline of 3000.00ms. If you expect test cases to take this long, you can use @settings(deadline=...) to either set a higher deadline, or to disable it with deadline=None.&#x27;) [single exception in FlakyFailure]
============= 1 failed, 611 passed, 4 skipped in 892.17s (0:14:52) =============</pre>

python313Packages.momepy
<pre>collecting 0 items
collecting 141 items / 1 error
collecting 252 items / 1 error
collected 254 items / 1 error

==================================== ERRORS ====================================
_______________ ERROR collecting momepy/tests/test_continuity.py _______________
ImportError while importing test module &#x27;/build/source/momepy/tests/test_continuity.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
momepy/tests/test_continuity.py:2: in &lt;module&gt;
    import neatnet
E   ModuleNotFoundError: No module named &#x27;neatnet&#x27;
=========================== short test summary info ============================
ERROR momepy/tests/test_continuity.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 4.63s ===============================</pre>

python313Packages.pandera
<pre>tests/strategies/test_strategies.py: 60 warnings
  /build/source/pandera/strategies/pandas_strategies.py:759: HypothesisWarning: bool(from_dtype(dtype(&#x27;int64&#x27;), allow_nan=False, allow_infinity=False)) is always True, did you mean to draw a value?
    if strategy:

tests/strategies/test_strategies.py: 840 warnings
  /build/source/tests/strategies/test_strategies.py:759: FutureWarning: The behavior of DataFrame.sum with axis=None is deprecated, in a future version this will reduce over both axes and return a scalar. To retain the old behavior, pass axis=0 (or do not pass axis)
    assert example.isna().sum(axis=None).item() &gt;= 0

tests/strategies/test_strategies.py: 767 warnings
  /build/source/tests/strategies/test_strategies.py:900: FutureWarning: DataFrame.applymap has been deprecated. Use DataFrame.map instead.
    return pandas_obj.applymap(lambda x: min_val &lt;= x &lt;= max_val)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_parses_correctly[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_parses_correctly[frictionless_schema1] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_primary_key[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_primary_key[frictionless_schema1] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_with_description_and_title[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
= 5 failed, 4088 passed, 4 skipped, 22 deselected, 29 xfailed, 8402 warnings in 1044.76s (0:17:24) =</pre>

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
    visuals={&#x27;dist&#x27;: {}},
    kind=&#x27;kde&#x27;,
    ci_prob=0.1,
)

You can reproduce this example by temporarily adding @reproduce_failure(&#x27;6.150.2&#x27;, b&#x27;AAFBAEEAAEEAKD+5mZmZmZma&#x27;) as a decorator on your test case
============= 1 failed, 611 passed, 4 skipped in 917.34s (0:15:17) =============</pre>

python314Packages.momepy
<pre>collecting 0 items
collecting 129 items / 1 error
collecting 212 items / 1 error
collected 254 items / 1 error

==================================== ERRORS ====================================
_______________ ERROR collecting momepy/tests/test_continuity.py _______________
ImportError while importing test module &#x27;/build/source/momepy/tests/test_continuity.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/qr0wqh2damb6asnyz4jkx61id5yg3qh2-python3-3.14.3/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
momepy/tests/test_continuity.py:2: in &lt;module&gt;
    import neatnet
E   ModuleNotFoundError: No module named &#x27;neatnet&#x27;
=========================== short test summary info ============================
ERROR momepy/tests/test_continuity.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 5.52s ===============================</pre>

python314Packages.pandera
<pre>tests/strategies/test_strategies.py: 60 warnings
  /build/source/pandera/strategies/pandas_strategies.py:759: HypothesisWarning: bool(from_dtype(dtype(&#x27;int64&#x27;), allow_nan=False, allow_infinity=False)) is always True, did you mean to draw a value?
    if strategy:

tests/strategies/test_strategies.py: 840 warnings
  /build/source/tests/strategies/test_strategies.py:759: FutureWarning: The behavior of DataFrame.sum with axis=None is deprecated, in a future version this will reduce over both axes and return a scalar. To retain the old behavior, pass axis=0 (or do not pass axis)
    assert example.isna().sum(axis=None).item() &gt;= 0

tests/strategies/test_strategies.py: 767 warnings
  /build/source/tests/strategies/test_strategies.py:900: FutureWarning: DataFrame.applymap has been deprecated. Use DataFrame.map instead.
    return pandas_obj.applymap(lambda x: min_val &lt;= x &lt;= max_val)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_parses_correctly[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_parses_correctly[frictionless_schema1] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_primary_key[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_primary_key[frictionless_schema1] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_with_description_and_title[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
= 5 failed, 4088 passed, 4 skipped, 22 deselected, 29 xfailed, 8400 warnings in 875.49s (0:14:35) =</pre>

---
### `aarch64-linux`

  :x: 28 packages failed to build:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- alpaca
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- newelle
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.argostranslate
- python313Packages.argostranslate.dist
- python313Packages.cltk
- python313Packages.cltk.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.momepy
- python313Packages.momepy.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.translatehtml
- python313Packages.translatehtml.dist
- python314Packages.momepy
- python314Packages.momepy.dist
- python314Packages.pandera
- python314Packages.pandera.dist

  :white_check_mark: 213 packages built:

- overturemaps
- overturemaps.dist
- pyspread
- pyspread.dist
- python313Packages.arviz
- python313Packages.arviz-plots
- python313Packages.arviz-plots.dist
- python313Packages.arviz.dist
- python313Packages.backtesting
- python313Packages.backtesting.dist
- python313Packages.bambi
- python313Packages.bambi.dist
- python313Packages.bokeh
- python313Packages.bokeh.dist
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.coiled
- python313Packages.coiled.dist
- python313Packages.corner
- python313Packages.corner.dist
- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.folium
- python313Packages.folium.dist
- python313Packages.geoarrow-pyarrow
- python313Packages.geoarrow-pyarrow.dist
- python313Packages.geodatasets
- python313Packages.geodatasets.dist
- python313Packages.geopandas
- python313Packages.geopandas.dist
- python313Packages.geoparquet
- python313Packages.geoparquet.dist
- python313Packages.holoviews
- python313Packages.holoviews.dist
- python313Packages.hvplot
- python313Packages.hvplot.dist
- python313Packages.inequality
- python313Packages.inequality.dist
- python313Packages.intake
- python313Packages.intake.dist
- python313Packages.kokoro
- python313Packages.kokoro.dist
- python313Packages.libpysal
- python313Packages.libpysal.dist
- python313Packages.lida
- python313Packages.lida.dist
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
- python313Packages.msticpy
- python313Packages.msticpy.dist
- python313Packages.nbsmoke
- python313Packages.nbsmoke.dist
- python313Packages.nutpie
- python313Packages.nutpie.dist
- python313Packages.odc-geo
- python313Packages.odc-geo.dist
- python313Packages.odc-loader
- python313Packages.odc-loader.dist
- python313Packages.odc-stac
- python313Packages.odc-stac.dist
- python313Packages.osmnx
- python313Packages.osmnx.dist
- python313Packages.panel
- python313Packages.panel.dist
- python313Packages.plotnine
- python313Packages.plotnine.dist
- python313Packages.pymc
- python313Packages.pymc.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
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
- python313Packages.streamlit-folium
- python313Packages.streamlit-folium.dist
- python313Packages.textacy
- python313Packages.textacy.dist
- python313Packages.textnets
- python313Packages.textnets.dist
- python313Packages.vmas
- python313Packages.vmas.dist
- python313Packages.wandb
- python313Packages.wandb.dist
- python313Packages.wktutils
- python313Packages.wktutils.dist
- python313Packages.xyzservices
- python313Packages.xyzservices.dist
- python314Packages.arviz-plots
- python314Packages.arviz-plots.dist
- python314Packages.backtesting
- python314Packages.backtesting.dist
- python314Packages.bokeh
- python314Packages.bokeh.dist
- python314Packages.bsuite
- python314Packages.bsuite.dist
- python314Packages.coiled
- python314Packages.coiled.dist
- python314Packages.folium
- python314Packages.folium.dist
- python314Packages.geoarrow-pyarrow
- python314Packages.geoarrow-pyarrow.dist
- python314Packages.geodatasets
- python314Packages.geodatasets.dist
- python314Packages.geopandas
- python314Packages.geopandas.dist
- python314Packages.geoparquet
- python314Packages.geoparquet.dist
- python314Packages.holoviews
- python314Packages.holoviews.dist
- python314Packages.hvplot
- python314Packages.hvplot.dist
- python314Packages.inequality
- python314Packages.inequality.dist
- python314Packages.intake
- python314Packages.intake.dist
- python314Packages.libpysal
- python314Packages.libpysal.dist
- python314Packages.lida
- python314Packages.lida.dist
- python314Packages.livelossplot
- python314Packages.livelossplot.dist
- python314Packages.mapclassify
- python314Packages.mapclassify.dist
- python314Packages.msticpy
- python314Packages.msticpy.dist
- python314Packages.nbsmoke
- python314Packages.nbsmoke.dist
- python314Packages.odc-geo
- python314Packages.odc-geo.dist
- python314Packages.odc-loader
- python314Packages.odc-loader.dist
- python314Packages.odc-stac
- python314Packages.odc-stac.dist
- python314Packages.osmnx
- python314Packages.osmnx.dist
- python314Packages.panel
- python314Packages.panel.dist
- python314Packages.plotnine
- python314Packages.plotnine.dist
- python314Packages.spacy-loggers
- python314Packages.spacy-loggers.dist
- python314Packages.streamlit-folium
- python314Packages.streamlit-folium.dist
- python314Packages.wandb
- python314Packages.wandb.dist
- python314Packages.wktutils
- python314Packages.wktutils.dist
- python314Packages.xyzservices
- python314Packages.xyzservices.dist
- supercell-wx

---

Error logs: `aarch64-linux`

python313Packages.momepy
<pre>configfile: pyproject.toml
collecting ...
collecting 0 items
collected 254 items / 1 error

==================================== ERRORS ====================================
_______________ ERROR collecting momepy/tests/test_continuity.py _______________
ImportError while importing test module &#x27;/build/source/momepy/tests/test_continuity.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/nnz5k19wbai97d7y2x11qaq6dgxzhq4w-python3-3.13.12/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
momepy/tests/test_continuity.py:2: in &lt;module&gt;
    import neatnet
E   ModuleNotFoundError: No module named &#x27;neatnet&#x27;
=========================== short test summary info ============================
ERROR momepy/tests/test_continuity.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 2.10s ===============================</pre>

python313Packages.pandera
<pre>tests/strategies/test_strategies.py: 60 warnings
  /build/source/pandera/strategies/pandas_strategies.py:759: HypothesisWarning: bool(from_dtype(dtype(&#x27;int64&#x27;), allow_nan=False, allow_infinity=False)) is always True, did you mean to draw a value?
    if strategy:

tests/strategies/test_strategies.py: 840 warnings
  /build/source/tests/strategies/test_strategies.py:759: FutureWarning: The behavior of DataFrame.sum with axis=None is deprecated, in a future version this will reduce over both axes and return a scalar. To retain the old behavior, pass axis=0 (or do not pass axis)
    assert example.isna().sum(axis=None).item() &gt;= 0

tests/strategies/test_strategies.py: 767 warnings
  /build/source/tests/strategies/test_strategies.py:900: FutureWarning: DataFrame.applymap has been deprecated. Use DataFrame.map instead.
    return pandas_obj.applymap(lambda x: min_val &lt;= x &lt;= max_val)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_parses_correctly[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_parses_correctly[frictionless_schema1] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_primary_key[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_primary_key[frictionless_schema1] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_with_description_and_title[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
= 5 failed, 4088 passed, 4 skipped, 22 deselected, 29 xfailed, 8402 warnings in 388.95s (0:06:28) =</pre>

python314Packages.momepy
<pre>collecting ...
collecting 0 items
collecting 252 items / 1 error
collected 254 items / 1 error

==================================== ERRORS ====================================
_______________ ERROR collecting momepy/tests/test_continuity.py _______________
ImportError while importing test module &#x27;/build/source/momepy/tests/test_continuity.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/s33vdxkahhrdbyrqyw8yn71kzr44l6a0-python3-3.14.3/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
momepy/tests/test_continuity.py:2: in &lt;module&gt;
    import neatnet
E   ModuleNotFoundError: No module named &#x27;neatnet&#x27;
=========================== short test summary info ============================
ERROR momepy/tests/test_continuity.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 2.41s ===============================</pre>

python314Packages.pandera
<pre>tests/strategies/test_strategies.py: 60 warnings
  /build/source/pandera/strategies/pandas_strategies.py:759: HypothesisWarning: bool(from_dtype(dtype(&#x27;int64&#x27;), allow_nan=False, allow_infinity=False)) is always True, did you mean to draw a value?
    if strategy:

tests/strategies/test_strategies.py: 840 warnings
  /build/source/tests/strategies/test_strategies.py:759: FutureWarning: The behavior of DataFrame.sum with axis=None is deprecated, in a future version this will reduce over both axes and return a scalar. To retain the old behavior, pass axis=0 (or do not pass axis)
    assert example.isna().sum(axis=None).item() &gt;= 0

tests/strategies/test_strategies.py: 767 warnings
  /build/source/tests/strategies/test_strategies.py:900: FutureWarning: DataFrame.applymap has been deprecated. Use DataFrame.map instead.
    return pandas_obj.applymap(lambda x: min_val &lt;= x &lt;= max_val)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_parses_correctly[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_parses_correctly[frictionless_schema1] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_primary_key[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_primary_key[frictionless_schema1] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_with_description_and_title[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
= 5 failed, 4088 passed, 4 skipped, 22 deselected, 29 xfailed, 8400 warnings in 434.87s (0:07:14) =</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.xyzservices
- python313Packages.xyzservices.dist
- python314Packages.xyzservices
- python314Packages.xyzservices.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 22 packages failed to build:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- python313Packages.inequality
- python313Packages.inequality.dist
- python313Packages.mapclassify
- python313Packages.mapclassify.dist
- python313Packages.momepy
- python313Packages.momepy.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python314Packages.inequality
- python314Packages.inequality.dist
- python314Packages.mapclassify
- python314Packages.mapclassify.dist
- python314Packages.momepy
- python314Packages.momepy.dist
- python314Packages.pandera
- python314Packages.pandera.dist
- tts
- tts.dist

  :white_check_mark: 194 packages built:

- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- overturemaps
- overturemaps.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.argostranslate
- python313Packages.argostranslate.dist
- python313Packages.arviz-plots
- python313Packages.arviz-plots.dist
- python313Packages.backtesting
- python313Packages.backtesting.dist
- python313Packages.bokeh
- python313Packages.bokeh.dist
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.cltk
- python313Packages.cltk.dist
- python313Packages.coiled
- python313Packages.coiled.dist
- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.folium
- python313Packages.folium.dist
- python313Packages.geoarrow-pyarrow
- python313Packages.geoarrow-pyarrow.dist
- python313Packages.geodatasets
- python313Packages.geodatasets.dist
- python313Packages.geopandas
- python313Packages.geopandas.dist
- python313Packages.geoparquet
- python313Packages.geoparquet.dist
- python313Packages.holoviews
- python313Packages.holoviews.dist
- python313Packages.hvplot
- python313Packages.hvplot.dist
- python313Packages.intake
- python313Packages.intake.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.libpysal
- python313Packages.libpysal.dist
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
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-index-vector-stores-qdrant.dist
- python313Packages.llama-index.dist
- python313Packages.msticpy
- python313Packages.msticpy.dist
- python313Packages.nbsmoke
- python313Packages.nbsmoke.dist
- python313Packages.odc-geo
- python313Packages.odc-geo.dist
- python313Packages.odc-loader
- python313Packages.odc-loader.dist
- python313Packages.odc-stac
- python313Packages.odc-stac.dist
- python313Packages.osmnx
- python313Packages.osmnx.dist
- python313Packages.panel
- python313Packages.panel.dist
- python313Packages.plotnine
- python313Packages.plotnine.dist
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
- python313Packages.streamlit-folium
- python313Packages.streamlit-folium.dist
- python313Packages.textacy
- python313Packages.textacy.dist
- python313Packages.textnets
- python313Packages.textnets.dist
- python313Packages.translatehtml
- python313Packages.translatehtml.dist
- python313Packages.wandb
- python313Packages.wandb.dist
- python313Packages.wktutils
- python313Packages.wktutils.dist
- python313Packages.xyzservices
- python313Packages.xyzservices.dist
- python314Packages.arviz-plots
- python314Packages.arviz-plots.dist
- python314Packages.backtesting
- python314Packages.backtesting.dist
- python314Packages.bokeh
- python314Packages.bokeh.dist
- python314Packages.bsuite
- python314Packages.bsuite.dist
- python314Packages.coiled
- python314Packages.coiled.dist
- python314Packages.folium
- python314Packages.folium.dist
- python314Packages.geoarrow-pyarrow
- python314Packages.geoarrow-pyarrow.dist
- python314Packages.geodatasets
- python314Packages.geodatasets.dist
- python314Packages.geopandas
- python314Packages.geopandas.dist
- python314Packages.geoparquet
- python314Packages.geoparquet.dist
- python314Packages.holoviews
- python314Packages.holoviews.dist
- python314Packages.hvplot
- python314Packages.hvplot.dist
- python314Packages.intake
- python314Packages.intake.dist
- python314Packages.k-diffusion
- python314Packages.k-diffusion.dist
- python314Packages.libpysal
- python314Packages.libpysal.dist
- python314Packages.livelossplot
- python314Packages.livelossplot.dist
- python314Packages.msticpy
- python314Packages.msticpy.dist
- python314Packages.nbsmoke
- python314Packages.nbsmoke.dist
- python314Packages.odc-geo
- python314Packages.odc-geo.dist
- python314Packages.odc-loader
- python314Packages.odc-loader.dist
- python314Packages.odc-stac
- python314Packages.odc-stac.dist
- python314Packages.osmnx
- python314Packages.osmnx.dist
- python314Packages.panel
- python314Packages.panel.dist
- python314Packages.plotnine
- python314Packages.plotnine.dist
- python314Packages.spacy-loggers
- python314Packages.spacy-loggers.dist
- python314Packages.streamlit-folium
- python314Packages.streamlit-folium.dist
- python314Packages.wandb
- python314Packages.wandb.dist
- python314Packages.wktutils
- python314Packages.wktutils.dist
- python314Packages.xyzservices
- python314Packages.xyzservices.dist

---

Error logs: `aarch64-darwin`

aider-chat-with-help
<pre>
        model = Model(&quot;gpt-4-32k&quot;)
&gt;       self.assertEqual(model.info[&quot;max_input_tokens&quot;], 32 * 1024)
                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       KeyError: &#x27;max_input_tokens&#x27;

tests/basic/test_models.py:47: KeyError
----------------------------- Captured stdout call -----------------------------
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno 8] nodename nor servname provided, or not known)&quot;))
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno 8] nodename nor servname provided, or not known)&quot;))
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno 8] nodename nor servname provided, or not known)&quot;))
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno 8] nodename nor servname provided, or not known)&quot;))
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno 8] nodename nor servname provided, or not known)&quot;))
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno 8] nodename nor servname provided, or not known)&quot;))
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno 8] nodename nor servname provided, or not known)&quot;))
=========================== short test summary info ============================
FAILED tests/basic/test_commands.py::TestCommands::test_cmd_read_only_with_image_file - AssertionError: 0 != 1
FAILED tests/basic/test_commands.py::TestCommands::test_cmd_tokens_output - AssertionError: False is not true
FAILED tests/basic/test_models.py::TestModels::test_max_context_tokens - KeyError: &#x27;max_input_tokens&#x27;
===== 3 failed, 456 passed, 1 skipped, 15 deselected in 303.83s (0:05:03) ======</pre>

python313Packages.mapclassify
<pre>FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_frameon - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_default[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_vlines[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_cmap[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_cmap_class[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_position[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_kwargs[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_mapclassify.py::TestPlots::test_histogram_plot[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_mapclassify.py::TestPlots::test_histogram_plot_despine[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_mapclassify.py::TestPlots::test_histogram_plot_linewidth[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_no_classify_default[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_pass_in_ax[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_classify_xy_redblue[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_divergent_revert_alpha_min_alpha[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_userdefined_colors[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_shifted_colormap[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_truncated_colormap[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_legend[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_legend_kwargs[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
=========== 24 failed, 60 passed, 2 deselected, 8 warnings in 15.02s ===========</pre>

python313Packages.pandera
<pre>tests/strategies/test_strategies.py: 60 warnings
  /nix/build/nix-9379-2861846894/source/pandera/strategies/pandas_strategies.py:759: HypothesisWarning: bool(from_dtype(dtype(&#x27;int64&#x27;), allow_nan=False, allow_infinity=False)) is always True, did you mean to draw a value?
    if strategy:

tests/strategies/test_strategies.py: 840 warnings
  /nix/build/nix-9379-2861846894/source/tests/strategies/test_strategies.py:759: FutureWarning: The behavior of DataFrame.sum with axis=None is deprecated, in a future version this will reduce over both axes and return a scalar. To retain the old behavior, pass axis=0 (or do not pass axis)
    assert example.isna().sum(axis=None).item() &gt;= 0

tests/strategies/test_strategies.py: 767 warnings
  /nix/build/nix-9379-2861846894/source/tests/strategies/test_strategies.py:900: FutureWarning: DataFrame.applymap has been deprecated. Use DataFrame.map instead.
    return pandas_obj.applymap(lambda x: min_val &lt;= x &lt;= max_val)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_parses_correctly[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_parses_correctly[frictionless_schema1] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_primary_key[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_primary_key[frictionless_schema1] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_with_description_and_title[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
= 5 failed, 4045 passed, 4 skipped, 29 deselected, 29 xfailed, 8395 warnings in 464.98s (0:07:44) =</pre>

python314Packages.mapclassify
<pre>FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_frameon - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_default[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_vlines[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_cmap[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_cmap_class[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_position[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_kwargs[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_mapclassify.py::TestPlots::test_histogram_plot[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_mapclassify.py::TestPlots::test_histogram_plot_despine[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_mapclassify.py::TestPlots::test_histogram_plot_linewidth[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_no_classify_default[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_pass_in_ax[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_classify_xy_redblue[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_divergent_revert_alpha_min_alpha[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_userdefined_colors[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_shifted_colormap[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_truncated_colormap[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_legend[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_legend_kwargs[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
=========== 24 failed, 60 passed, 2 deselected, 8 warnings in 8.59s ============</pre>

python314Packages.pandera
<pre>tests/strategies/test_strategies.py: 60 warnings
  /nix/build/nix-9379-2861846928/source/pandera/strategies/pandas_strategies.py:759: HypothesisWarning: bool(from_dtype(dtype(&#x27;int64&#x27;), allow_nan=False, allow_infinity=False)) is always True, did you mean to draw a value?
    if strategy:

tests/strategies/test_strategies.py: 840 warnings
  /nix/build/nix-9379-2861846928/source/tests/strategies/test_strategies.py:759: FutureWarning: The behavior of DataFrame.sum with axis=None is deprecated, in a future version this will reduce over both axes and return a scalar. To retain the old behavior, pass axis=0 (or do not pass axis)
    assert example.isna().sum(axis=None).item() &gt;= 0

tests/strategies/test_strategies.py: 767 warnings
  /nix/build/nix-9379-2861846928/source/tests/strategies/test_strategies.py:900: FutureWarning: DataFrame.applymap has been deprecated. Use DataFrame.map instead.
    return pandas_obj.applymap(lambda x: min_val &lt;= x &lt;= max_val)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_parses_correctly[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_parses_correctly[frictionless_schema1] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_primary_key[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_primary_key[frictionless_schema1] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_with_description_and_title[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
= 5 failed, 4045 passed, 4 skipped, 29 deselected, 29 xfailed, 8394 warnings in 475.79s (0:07:55) =</pre>
