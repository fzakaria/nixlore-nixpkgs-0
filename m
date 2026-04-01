From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.google-cloud-datacatalog: fix broken update
Date: Wed, 01 Apr 2026 19:02:56 +0000
Message-ID: <503899.c4172341400@nixpkgs.nixlore.dev>
In-Reply-To: <503899@nixpkgs.nixlore.dev>
References: <503899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503899#issuecomment-4172341400
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 503899`
Commit: `29e0c12ee8a0ebf40ec46770d4d46b111d75ec39`

---
### `aarch64-darwin`

  :x: 16 packages failed to build:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- python313Packages.energyflow
- python313Packages.energyflow.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python314Packages.dbt-bigquery
- python314Packages.dbt-bigquery.dist
- python314Packages.pandera
- python314Packages.pandera.dist
- tts
- tts.dist

  :white_check_mark: 431 packages built:

- apkleaks
- apkleaks.dist
- checkov
- checkov.dist
- cve-bin-tool
- cve-bin-tool.dist
- das
- das.dist
- deeptools
- deeptools.dist
- exegol
- exegol.dist
- flatten-references-graph
- flatten-references-graph.dist
- harlequin
- harlequin.dist
- heretic (python313Packages.heretic-llm)
- heretic.dist (python313Packages.heretic-llm.dist)
- jadx
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- marimo (python313Packages.marimo)
- marimo.dist (python313Packages.marimo.dist)
- multiqc
- multiqc.dist
- prowler
- prowler.dist
- python313Packages.altair
- python313Packages.altair.dist
- python313Packages.amd-quark
- python313Packages.amd-quark.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.argostranslate
- python313Packages.argostranslate.dist
- python313Packages.arviz-plots
- python313Packages.arviz-plots.dist
- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python313Packages.backtesting
- python313Packages.backtesting.dist
- python313Packages.bokeh
- python313Packages.bokeh.dist
- python313Packages.bumps
- python313Packages.bumps.dist
- python313Packages.cltk
- python313Packages.cltk.dist
- python313Packages.coiled
- python313Packages.coiled.dist
- python313Packages.compressai
- python313Packages.compressai.dist
- python313Packages.dash
- python313Packages.dash-bootstrap-components
- python313Packages.dash-bootstrap-components.dist
- python313Packages.dash-bootstrap-templates
- python313Packages.dash-bootstrap-templates.dist
- python313Packages.dash.dist
- python313Packages.dbt-bigquery
- python313Packages.dbt-bigquery.dist
- python313Packages.experiment-utilities
- python313Packages.experiment-utilities.dist
- python313Packages.explorerscript
- python313Packages.explorerscript.dist
- python313Packages.extra-streamlit-components
- python313Packages.extra-streamlit-components.dist
- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.formulaic
- python313Packages.formulaic.dist
- python313Packages.google-cloud-bigquery
- python313Packages.google-cloud-bigquery.dist
- python313Packages.google-cloud-datacatalog
- python313Packages.google-cloud-datacatalog.dist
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
- python313Packages.igraph
- python313Packages.igraph.dist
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
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.leidenalg
- python313Packages.leidenalg.dist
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
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-index-vector-stores-qdrant.dist
- python313Packages.llama-index.dist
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
- python313Packages.niworkflows
- python313Packages.niworkflows.dist
- python313Packages.optuna
- python313Packages.optuna-dashboard
- python313Packages.optuna-dashboard.dist
- python313Packages.optuna.dist
- python313Packages.pandantic
- python313Packages.pandantic.dist
- python313Packages.pandas-stubs
- python313Packages.pandas-stubs.dist
- python313Packages.panel
- python313Packages.panel.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.plopp
- python313Packages.plopp.dist
- python313Packages.plotly
- python313Packages.plotly.dist
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
- python313Packages.pybids
- python313Packages.pybids.dist
- python313Packages.pyiceberg
- python313Packages.pyiceberg.dist
- python313Packages.pymoo
- python313Packages.pymoo.dist
- python313Packages.pyreadstat
- python313Packages.pyreadstat.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python313Packages.sasmodels
- python313Packages.sasmodels.dist
- python313Packages.scikit-tda
- python313Packages.scikit-tda.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- python313Packages.skops
- python313Packages.skops.dist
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
- python313Packages.storage3
- python313Packages.storage3.dist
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
- python313Packages.supabase
- python313Packages.supabase.dist
- python313Packages.synergy
- python313Packages.synergy.dist
- python313Packages.tcia-utils
- python313Packages.tcia-utils.dist
- python313Packages.templateflow
- python313Packages.templateflow.dist
- python313Packages.textacy
- python313Packages.textacy.dist
- python313Packages.textnets
- python313Packages.textnets.dist
- python313Packages.translatehtml
- python313Packages.translatehtml.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python313Packages.vega
- python313Packages.vega.dist
- python313Packages.vegafusion
- python313Packages.vegafusion.dist
- python313Packages.wandb
- python313Packages.wandb.dist
- python314Packages.altair
- python314Packages.altair.dist
- python314Packages.amd-quark
- python314Packages.amd-quark.dist
- python314Packages.arviz-plots
- python314Packages.arviz-plots.dist
- python314Packages.ax-platform
- python314Packages.ax-platform.dist
- python314Packages.backtesting
- python314Packages.backtesting.dist
- python314Packages.bokeh
- python314Packages.bokeh.dist
- python314Packages.bumps
- python314Packages.bumps.dist
- python314Packages.coiled
- python314Packages.coiled.dist
- python314Packages.compressai
- python314Packages.compressai.dist
- python314Packages.dash
- python314Packages.dash-bootstrap-components
- python314Packages.dash-bootstrap-components.dist
- python314Packages.dash-bootstrap-templates
- python314Packages.dash-bootstrap-templates.dist
- python314Packages.dash.dist
- python314Packages.experiment-utilities
- python314Packages.experiment-utilities.dist
- python314Packages.explorerscript
- python314Packages.explorerscript.dist
- python314Packages.extra-streamlit-components
- python314Packages.extra-streamlit-components.dist
- python314Packages.formulaic
- python314Packages.formulaic.dist
- python314Packages.google-cloud-bigquery
- python314Packages.google-cloud-bigquery.dist
- python314Packages.google-cloud-datacatalog
- python314Packages.google-cloud-datacatalog.dist
- python314Packages.gradio
- python314Packages.gradio.dist
- python314Packages.great-tables
- python314Packages.great-tables.dist
- python314Packages.harlequin-bigquery
- python314Packages.harlequin-bigquery.dist
- python314Packages.heretic-llm
- python314Packages.heretic-llm.dist
- python314Packages.holoviews
- python314Packages.holoviews.dist
- python314Packages.hvplot
- python314Packages.hvplot.dist
- python314Packages.igraph
- python314Packages.igraph.dist
- python314Packages.intake
- python314Packages.intake.dist
- python314Packages.iplotx
- python314Packages.iplotx.dist
- python314Packages.itables
- python314Packages.itables.dist
- python314Packages.k-diffusion
- python314Packages.k-diffusion.dist
- python314Packages.kmapper
- python314Packages.kmapper.dist
- python314Packages.layoutparser
- python314Packages.layoutparser.dist
- python314Packages.leidenalg
- python314Packages.leidenalg.dist
- python314Packages.lifelines
- python314Packages.lifelines.dist
- python314Packages.linearmodels
- python314Packages.linearmodels.dist
- python314Packages.livelossplot
- python314Packages.livelossplot.dist
- python314Packages.marimo
- python314Packages.marimo.dist
- python314Packages.mlcroissant
- python314Packages.mlcroissant.dist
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
- python314Packages.niworkflows
- python314Packages.niworkflows.dist
- python314Packages.optuna
- python314Packages.optuna-dashboard
- python314Packages.optuna-dashboard.dist
- python314Packages.optuna.dist
- python314Packages.pandantic
- python314Packages.pandantic.dist
- python314Packages.pandas-stubs
- python314Packages.pandas-stubs.dist
- python314Packages.panel
- python314Packages.panel.dist
- python314Packages.pdfplumber
- python314Packages.pdfplumber.dist
- python314Packages.plopp
- python314Packages.plopp.dist
- python314Packages.plotly
- python314Packages.plotly.dist
- python314Packages.pyannote-pipeline
- python314Packages.pyannote-pipeline.dist
- python314Packages.pybids
- python314Packages.pybids.dist
- python314Packages.pymoo
- python314Packages.pymoo.dist
- python314Packages.pyreadstat
- python314Packages.pyreadstat.dist
- python314Packages.reflex
- python314Packages.reflex-chakra
- python314Packages.reflex-chakra.dist
- python314Packages.reflex.dist
- python314Packages.sasmodels
- python314Packages.sasmodels.dist
- python314Packages.scikit-tda
- python314Packages.scikit-tda.dist
- python314Packages.shiny
- python314Packages.shiny.dist
- python314Packages.skops
- python314Packages.skops.dist
- python314Packages.smolagents
- python314Packages.smolagents.dist
- python314Packages.spacy-loggers
- python314Packages.spacy-loggers.dist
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
- python314Packages.synergy
- python314Packages.synergy.dist
- python314Packages.tcia-utils
- python314Packages.tcia-utils.dist
- python314Packages.templateflow
- python314Packages.templateflow.dist
- python314Packages.unstructured-inference
- python314Packages.unstructured-inference.dist
- python314Packages.vega
- python314Packages.vega.dist
- python314Packages.vegafusion
- python314Packages.vegafusion.dist
- python314Packages.wandb
- python314Packages.wandb.dist
- quark-engine
- quark-engine.dist
- rembg
- rembg.dist
- sptk
- theharvester
- theharvester.dist
- tocpdf
- tocpdf.dist
- unstructured-api

---

Error logs: `aarch64-darwin`

aider-chat-full
<pre>        model = Model(&quot;gpt-3.5-turbo-16k&quot;)
        self.assertEqual(model.info[&quot;max_input_tokens&quot;], 16385)

        model = Model(&quot;gpt-3.5-turbo-1106&quot;)
        self.assertEqual(model.info[&quot;max_input_tokens&quot;], 16385)

        model = Model(&quot;gpt-4&quot;)
        self.assertEqual(model.info[&quot;max_input_tokens&quot;], 8 * 1024)

        model = Model(&quot;gpt-4-32k&quot;)
&gt;       self.assertEqual(model.info[&quot;max_input_tokens&quot;], 32 * 1024)
                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       KeyError: &#x27;max_input_tokens&#x27;

tests/basic/test_models.py:47: KeyError
=========================== short test summary info ============================
FAILED tests/basic/test_commands.py::TestCommands::test_cmd_read_only_with_image_file - AssertionError: 0 != 1
FAILED tests/basic/test_commands.py::TestCommands::test_cmd_tokens_output - AssertionError: False is not true
FAILED tests/basic/test_models.py::TestModels::test_max_context_tokens - KeyError: &#x27;max_input_tokens&#x27;
=========== 3 failed, 456 passed, 1 skipped, 15 deselected in 54.71s ===========</pre>

aider-chat-with-browser
<pre>        model = Model(&quot;gpt-3.5-turbo-16k&quot;)
        self.assertEqual(model.info[&quot;max_input_tokens&quot;], 16385)

        model = Model(&quot;gpt-3.5-turbo-1106&quot;)
        self.assertEqual(model.info[&quot;max_input_tokens&quot;], 16385)

        model = Model(&quot;gpt-4&quot;)
        self.assertEqual(model.info[&quot;max_input_tokens&quot;], 8 * 1024)

        model = Model(&quot;gpt-4-32k&quot;)
&gt;       self.assertEqual(model.info[&quot;max_input_tokens&quot;], 32 * 1024)
                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       KeyError: &#x27;max_input_tokens&#x27;

tests/basic/test_models.py:47: KeyError
=========================== short test summary info ============================
FAILED tests/basic/test_commands.py::TestCommands::test_cmd_read_only_with_image_file - AssertionError: 0 != 1
FAILED tests/basic/test_commands.py::TestCommands::test_cmd_tokens_output - AssertionError: False is not true
FAILED tests/basic/test_models.py::TestModels::test_max_context_tokens - KeyError: &#x27;max_input_tokens&#x27;
===== 3 failed, 456 passed, 1 skipped, 15 deselected in 137.11s (0:02:17) ======</pre>

aider-chat-with-help
<pre>        model = Model(&quot;gpt-3.5-turbo-16k&quot;)
        self.assertEqual(model.info[&quot;max_input_tokens&quot;], 16385)

        model = Model(&quot;gpt-3.5-turbo-1106&quot;)
        self.assertEqual(model.info[&quot;max_input_tokens&quot;], 16385)

        model = Model(&quot;gpt-4&quot;)
        self.assertEqual(model.info[&quot;max_input_tokens&quot;], 8 * 1024)

        model = Model(&quot;gpt-4-32k&quot;)
&gt;       self.assertEqual(model.info[&quot;max_input_tokens&quot;], 32 * 1024)
                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       KeyError: &#x27;max_input_tokens&#x27;

tests/basic/test_models.py:47: KeyError
=========================== short test summary info ============================
FAILED tests/basic/test_commands.py::TestCommands::test_cmd_read_only_with_image_file - AssertionError: 0 != 1
FAILED tests/basic/test_commands.py::TestCommands::test_cmd_tokens_output - AssertionError: False is not true
FAILED tests/basic/test_models.py::TestModels::test_max_context_tokens - KeyError: &#x27;max_input_tokens&#x27;
===== 3 failed, 456 passed, 1 skipped, 15 deselected in 120.36s (0:02:00) ======</pre>

python313Packages.pandera
<pre>tests/strategies/test_strategies.py: 60 warnings
  /nix/var/nix/b/781ax8yxp600hyk48sc9vym6jg/source/pandera/strategies/pandas_strategies.py:759: HypothesisWarning: bool(from_dtype(dtype(&#x27;int64&#x27;), allow_nan=False, allow_infinity=False)) is always True, did you mean to draw a value?
    if strategy:

tests/strategies/test_strategies.py: 840 warnings
  /nix/var/nix/b/781ax8yxp600hyk48sc9vym6jg/source/tests/strategies/test_strategies.py:759: FutureWarning: The behavior of DataFrame.sum with axis=None is deprecated, in a future version this will reduce over both axes and return a scalar. To retain the old behavior, pass axis=0 (or do not pass axis)
    assert example.isna().sum(axis=None).item() &gt;= 0

tests/strategies/test_strategies.py: 767 warnings
  /nix/var/nix/b/781ax8yxp600hyk48sc9vym6jg/source/tests/strategies/test_strategies.py:900: FutureWarning: DataFrame.applymap has been deprecated. Use DataFrame.map instead.
    return pandas_obj.applymap(lambda x: min_val &lt;= x &lt;= max_val)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_parses_correctly[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_parses_correctly[frictionless_schema1] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_primary_key[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_primary_key[frictionless_schema1] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_with_description_and_title[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
= 5 failed, 4045 passed, 4 skipped, 29 deselected, 29 xfailed, 8395 warnings in 208.40s (0:03:28) =</pre>

python314Packages.pandera
<pre>tests/strategies/test_strategies.py: 60 warnings
  /nix/var/nix/b/63jg2c2ixdcpr7sp7wbz17yizf/source/pandera/strategies/pandas_strategies.py:759: HypothesisWarning: bool(from_dtype(dtype(&#x27;int64&#x27;), allow_nan=False, allow_infinity=False)) is always True, did you mean to draw a value?
    if strategy:

tests/strategies/test_strategies.py: 840 warnings
  /nix/var/nix/b/63jg2c2ixdcpr7sp7wbz17yizf/source/tests/strategies/test_strategies.py:759: FutureWarning: The behavior of DataFrame.sum with axis=None is deprecated, in a future version this will reduce over both axes and return a scalar. To retain the old behavior, pass axis=0 (or do not pass axis)
    assert example.isna().sum(axis=None).item() &gt;= 0

tests/strategies/test_strategies.py: 767 warnings
  /nix/var/nix/b/63jg2c2ixdcpr7sp7wbz17yizf/source/tests/strategies/test_strategies.py:900: FutureWarning: DataFrame.applymap has been deprecated. Use DataFrame.map instead.
    return pandas_obj.applymap(lambda x: min_val &lt;= x &lt;= max_val)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_parses_correctly[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_parses_correctly[frictionless_schema1] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_primary_key[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_primary_key[frictionless_schema1] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_with_description_and_title[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
= 5 failed, 4045 passed, 4 skipped, 29 deselected, 29 xfailed, 8394 warnings in 182.15s (0:03:02) =</pre>
