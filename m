From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ibis-framework: fix build against duckdb 1.5.1
Date: Sat, 11 Apr 2026 21:50:56 +0000
Message-ID: <509064.c4230240975@nixpkgs.nixlore.dev>
In-Reply-To: <509064@nixpkgs.nixlore.dev>
References: <509064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509064#issuecomment-4230240975
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 509064`
Commit: `70a53e71054be158e5727845412efaadf630263d`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- picosnitch
- picosnitch.dist

  :x: 18 packages failed to build:

- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.skytemple-dtef
- python313Packages.skytemple-dtef.dist
- python313Packages.skytemple-files
- python313Packages.skytemple-files.dist
- python313Packages.skytemple-ssb-debugger
- python313Packages.skytemple-ssb-debugger.dist
- python314Packages.pandera
- python314Packages.pandera.dist
- python314Packages.skytemple-dtef
- python314Packages.skytemple-dtef.dist
- python314Packages.skytemple-files
- python314Packages.skytemple-files.dist
- python314Packages.skytemple-ssb-debugger
- python314Packages.skytemple-ssb-debugger.dist
- skytemple
- skytemple.dist

  :white_check_mark: 478 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- alpaca
- apkleaks
- apkleaks.dist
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
- marimo (python313Packages.marimo)
- marimo.dist (python313Packages.marimo.dist)
- meshtastic
- meshtastic.dist
- multiqc
- multiqc.dist
- newelle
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
- python313Packages.arviz
- python313Packages.arviz-plots
- python313Packages.arviz-plots.dist
- python313Packages.arviz.dist
- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python313Packages.backtesting
- python313Packages.backtesting.dist
- python313Packages.bambi
- python313Packages.bambi.dist
- python313Packages.bokeh
- python313Packages.bokeh.dist
- python313Packages.bumps
- python313Packages.bumps.dist
- python313Packages.cltk
- python313Packages.cltk.dist
- python313Packages.clu
- python313Packages.clu.dist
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
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.energyflow
- python313Packages.energyflow.dist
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
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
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
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.kmapper
- python313Packages.kmapper.dist
- python313Packages.kokoro
- python313Packages.kokoro.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.leidenalg
- python313Packages.leidenalg.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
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
- python313Packages.panel
- python313Packages.panel.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.plopp
- python313Packages.plopp.dist
- python313Packages.plotly
- python313Packages.plotly.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
- python313Packages.pybids
- python313Packages.pybids.dist
- python313Packages.pymc
- python313Packages.pymc.dist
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
- python313Packages.skrl
- python313Packages.skrl.dist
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
- python313Packages.wandb
- python313Packages.wandb.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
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
- python314Packages.crewai
- python314Packages.crewai.dist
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
- python314Packages.ibis-framework
- python314Packages.ibis-framework.dist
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
- python314Packages.pyannote-audio
- python314Packages.pyannote-audio.dist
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
- quark-engine
- quark-engine.dist
- rembg
- rembg.dist
- sasview
- sasview.dist
- sptk
- strictdoc
- strictdoc.dist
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

python313Packages.pandera
<pre>FAILED tests/ibis/test_ibis_builtin_checks.py::TestInRangeCheck::test_inrange_exclude_min_only_check[data12-Time-in_range] - pandera.errors.SchemaError: BinderException(&quot;Binder Error: Cannot compare values of type TIME_NS and type TIME - an explicit cast is required&quot;)
FAILED tests/ibis/test_ibis_builtin_checks.py::TestInRangeCheck::test_inrange_exclude_min_only_check[data12-Time-between] - pandera.errors.SchemaError: BinderException(&quot;Binder Error: Cannot compare values of type TIME_NS and type TIME - an explicit cast is required&quot;)
FAILED tests/ibis/test_ibis_builtin_checks.py::TestInRangeCheck::test_inrange_exclude_max_only_check[data12-Time-in_range] - pandera.errors.SchemaError: BinderException(&quot;Binder Error: Cannot compare values of type TIME_NS and type TIME - an explicit cast is required&quot;)
FAILED tests/ibis/test_ibis_builtin_checks.py::TestInRangeCheck::test_inrange_exclude_max_only_check[data12-Time-between] - pandera.errors.SchemaError: BinderException(&quot;Binder Error: Cannot compare values of type TIME_NS and type TIME - an explicit cast is required&quot;)
FAILED tests/ibis/test_ibis_builtin_checks.py::TestInRangeCheck::test_inrange_include_min_max_check[data12-Time-in_range] - pandera.errors.SchemaError: BinderException(&quot;Binder Error: Cannot mix values of type TIME_NS and TIME in BETWEEN clause - an explicit cast is required&quot;)
FAILED tests/ibis/test_ibis_builtin_checks.py::TestInRangeCheck::test_inrange_include_min_max_check[data12-Time-between] - pandera.errors.SchemaError: BinderException(&quot;Binder Error: Cannot mix values of type TIME_NS and TIME in BETWEEN clause - an explicit cast is required&quot;)
FAILED tests/ibis/test_ibis_builtin_checks.py::TestIsInCheck::test_isin_check[data13-Time] - pandera.errors.SchemaError: ConversionException(&quot;Conversion Error: Unimplemented type for cast (TIME -&gt; TIME_NS)

LINE 1: ... t2 POSITIONAL JOIN (SELECT (t0.code IN (make_time(10, 0, 0.0))) AS code__check_output__ FROM ibis_pandas_memtable_6nuq26...
                                                                         ^&quot;)
FAILED tests/ibis/test_ibis_builtin_checks.py::TestNotInCheck::test_notin_check[data13-Time] - pandera.errors.SchemaError: ConversionException(&quot;Conversion Error: Unimplemented type for cast (TIME -&gt; TIME_NS)

LINE 1: ...TIONAL JOIN (SELECT (t0.code NOT IN (make_time(10, 0, 0.0), make_time(11, 0, 0.0))) AS code__check_output__ FROM ibis_...
                                                                      ^&quot;)
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_parses_correctly[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_parses_correctly[frictionless_schema1] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_primary_key[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_primary_key[frictionless_schema1] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_with_description_and_title[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
= 27 failed, 4066 passed, 4 skipped, 22 deselected, 29 xfailed, 8402 warnings in 234.80s (0:03:54) =</pre>

python313Packages.skytemple-files
<pre>adding &#x27;skytemple_files/script/ssb/header.py&#x27;
adding &#x27;skytemple_files/script/ssb/model.py&#x27;
adding &#x27;skytemple_files/script/ssb/script_compiler.py&#x27;
adding &#x27;skytemple_files/script/ssb/ssb_number.py&#x27;
adding &#x27;skytemple_files/script/ssb/writer.py&#x27;
adding &#x27;skytemple_files-1.8.5.dist-info/licenses/LICENSE&#x27;
adding &#x27;skytemple_files-1.8.5.dist-info/METADATA&#x27;
adding &#x27;skytemple_files-1.8.5.dist-info/WHEEL&#x27;
adding &#x27;skytemple_files-1.8.5.dist-info/entry_points.txt&#x27;
adding &#x27;skytemple_files-1.8.5.dist-info/top_level.txt&#x27;
adding &#x27;skytemple_files-1.8.5.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built skytemple_files-1.8.5-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for skytemple_files-1.8.5-py3-none-any.whl
  - pmdsky-debug-py==10.0.48 not satisfied by version 10.2.26</pre>

python314Packages.pandera
<pre>FAILED tests/ibis/test_ibis_builtin_checks.py::TestInRangeCheck::test_inrange_exclude_min_only_check[data12-Time-in_range] - pandera.errors.SchemaError: BinderException(&quot;Binder Error: Cannot compare values of type TIME_NS and type TIME - an explicit cast is required&quot;)
FAILED tests/ibis/test_ibis_builtin_checks.py::TestInRangeCheck::test_inrange_exclude_min_only_check[data12-Time-between] - pandera.errors.SchemaError: BinderException(&quot;Binder Error: Cannot compare values of type TIME_NS and type TIME - an explicit cast is required&quot;)
FAILED tests/ibis/test_ibis_builtin_checks.py::TestInRangeCheck::test_inrange_exclude_max_only_check[data12-Time-in_range] - pandera.errors.SchemaError: BinderException(&quot;Binder Error: Cannot compare values of type TIME_NS and type TIME - an explicit cast is required&quot;)
FAILED tests/ibis/test_ibis_builtin_checks.py::TestInRangeCheck::test_inrange_exclude_max_only_check[data12-Time-between] - pandera.errors.SchemaError: BinderException(&quot;Binder Error: Cannot compare values of type TIME_NS and type TIME - an explicit cast is required&quot;)
FAILED tests/ibis/test_ibis_builtin_checks.py::TestInRangeCheck::test_inrange_include_min_max_check[data12-Time-in_range] - pandera.errors.SchemaError: BinderException(&quot;Binder Error: Cannot mix values of type TIME_NS and TIME in BETWEEN clause - an explicit cast is required&quot;)
FAILED tests/ibis/test_ibis_builtin_checks.py::TestInRangeCheck::test_inrange_include_min_max_check[data12-Time-between] - pandera.errors.SchemaError: BinderException(&quot;Binder Error: Cannot mix values of type TIME_NS and TIME in BETWEEN clause - an explicit cast is required&quot;)
FAILED tests/ibis/test_ibis_builtin_checks.py::TestIsInCheck::test_isin_check[data13-Time] - pandera.errors.SchemaError: ConversionException(&quot;Conversion Error: Unimplemented type for cast (TIME -&gt; TIME_NS)

LINE 1: ... t2 POSITIONAL JOIN (SELECT (t0.code IN (make_time(10, 0, 0.0))) AS code__check_output__ FROM ibis_pandas_memtable_fbwrp6...
                                                                         ^&quot;)
FAILED tests/ibis/test_ibis_builtin_checks.py::TestNotInCheck::test_notin_check[data13-Time] - pandera.errors.SchemaError: ConversionException(&quot;Conversion Error: Unimplemented type for cast (TIME -&gt; TIME_NS)

LINE 1: ...TIONAL JOIN (SELECT (t0.code NOT IN (make_time(10, 0, 0.0), make_time(11, 0, 0.0))) AS code__check_output__ FROM ibis_...
                                                                      ^&quot;)
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_parses_correctly[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_parses_correctly[frictionless_schema1] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_primary_key[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_primary_key[frictionless_schema1] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_with_description_and_title[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
= 27 failed, 4066 passed, 4 skipped, 22 deselected, 29 xfailed, 8400 warnings in 254.13s (0:04:14) =</pre>
