From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python314Packages.ploomber-core: disable outdated tests; ...ploomber-extension:drop
Date: Tue, 24 Feb 2026 03:34:04 +0000
Message-ID: <491152.c3948718618@nixpkgs.nixlore.dev>
In-Reply-To: <491152@nixpkgs.nixlore.dev>
References: <491152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491152#issuecomment-3948718618
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 491152`
Commit: `aa9259165a95296fb826c81a322f7422baebeaaa`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- picosnitch
- picosnitch.dist

  :x: 374 packages failed to build:

- aider-chat-full
- aider-chat-full.dist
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
- python313Packages.bambi
- python313Packages.bambi.dist
- python313Packages.bumps
- python313Packages.bumps.dist
- python313Packages.chart-studio
- python313Packages.chart-studio.dist
- python313Packages.cltk
- python313Packages.cltk.dist
- python313Packages.clu
- python313Packages.clu.dist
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
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.energyflow
- python313Packages.energyflow.dist
- python313Packages.experiment-utilities
- python313Packages.experiment-utilities.dist
- python313Packages.explorerscript
- python313Packages.explorerscript.dist
- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.holistic-trace-analysis
- python313Packages.holistic-trace-analysis.dist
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
- python313Packages.kokoro
- python313Packages.kokoro.dist
- python313Packages.leidenalg
- python313Packages.leidenalg.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.lida
- python313Packages.lida.dist
- python313Packages.linearmodels
- python313Packages.linearmodels.dist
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
- python313Packages.msticpy
- python313Packages.msticpy.dist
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
- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.panel
- python313Packages.panel.dist
- python313Packages.plopp
- python313Packages.plopp.dist
- python313Packages.plotly
- python313Packages.plotly.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
- python313Packages.pyiceberg
- python313Packages.pyiceberg.dist
- python313Packages.pymc
- python313Packages.pymc.dist
- python313Packages.pymoo
- python313Packages.pymoo.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python313Packages.sasmodels
- python313Packages.sasmodels.dist
- python313Packages.scikit-tda
- python313Packages.scikit-tda.dist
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
- python313Packages.translatehtml
- python313Packages.translatehtml.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python313Packages.vegafusion
- python313Packages.vegafusion.dist
- python313Packages.wandb
- python313Packages.wandb.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python314Packages.arviz-plots
- python314Packages.arviz-plots.dist
- python314Packages.bumps
- python314Packages.bumps.dist
- python314Packages.chart-studio
- python314Packages.chart-studio.dist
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
- python314Packages.gradio
- python314Packages.gradio.dist
- python314Packages.holistic-trace-analysis
- python314Packages.holistic-trace-analysis.dist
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
- python314Packages.leidenalg
- python314Packages.leidenalg.dist
- python314Packages.lida
- python314Packages.lida.dist
- python314Packages.linearmodels
- python314Packages.linearmodels.dist
- python314Packages.marimo
- python314Packages.marimo.dist
- python314Packages.meshtastic
- python314Packages.meshtastic.dist
- python314Packages.mlcroissant
- python314Packages.mlcroissant.dist
- python314Packages.msticpy
- python314Packages.msticpy.dist
- python314Packages.nbsmoke
- python314Packages.nbsmoke.dist
- python314Packages.neurokit2
- python314Packages.neurokit2.dist
- python314Packages.niaarm
- python314Packages.niaarm.dist
- python314Packages.niworkflows
- python314Packages.niworkflows.dist
- python314Packages.pandera
- python314Packages.pandera.dist
- python314Packages.panel
- python314Packages.panel.dist
- python314Packages.plopp
- python314Packages.plopp.dist
- python314Packages.plotly
- python314Packages.plotly.dist
- python314Packages.reflex
- python314Packages.reflex-chakra
- python314Packages.reflex-chakra.dist
- python314Packages.reflex.dist
- python314Packages.sasmodels
- python314Packages.sasmodels.dist
- python314Packages.scikit-tda
- python314Packages.scikit-tda.dist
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
- python314Packages.synergy
- python314Packages.synergy.dist
- python314Packages.templateflow
- python314Packages.templateflow.dist
- python314Packages.txtai
- python314Packages.txtai.dist
- python314Packages.unstructured-inference
- python314Packages.unstructured-inference.dist
- python314Packages.vegafusion
- python314Packages.vegafusion.dist
- python314Packages.wandb
- python314Packages.wandb.dist
- quark-engine
- quark-engine.dist
- rembg
- rembg.dist
- sasview
- sasview.dist
- skytemple
- skytemple.dist
- sptk
- theharvester
- theharvester.dist
- tts
- tts.dist
- unstructured-api
- whisper-ctranslate2
- whisper-ctranslate2.dist

  :white_check_mark: 138 packages built:

- aider-chat-with-browser
- aider-chat-with-browser.dist
- python313Packages.altair
- python313Packages.altair.dist
- python313Packages.backtesting
- python313Packages.backtesting.dist
- python313Packages.bokeh
- python313Packages.bokeh.dist
- python313Packages.coiled
- python313Packages.coiled.dist
- python313Packages.extra-streamlit-components
- python313Packages.extra-streamlit-components.dist
- python313Packages.formulaic
- python313Packages.formulaic.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.heudiconv
- python313Packages.heudiconv.dist
- python313Packages.jupysql
- python313Packages.jupysql-plugin
- python313Packages.jupysql-plugin.dist
- python313Packages.jupysql.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.lifelines
- python313Packages.lifelines.dist
- python313Packages.livelossplot
- python313Packages.livelossplot.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.narwhals
- python313Packages.narwhals.dist
- python313Packages.nipype
- python313Packages.nipype.dist
- python313Packages.pandantic
- python313Packages.pandantic.dist
- python313Packages.pandas-stubs
- python313Packages.pandas-stubs.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.ploomber-core
- python313Packages.ploomber-core.dist
- python313Packages.pybids
- python313Packages.pybids.dist
- python313Packages.pyreadstat
- python313Packages.pyreadstat.dist
- python313Packages.pyspark
- python313Packages.pyspark.dist
- python313Packages.shiny
- python313Packages.shiny.dist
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
- python313Packages.vega
- python313Packages.vega.dist
- python314Packages.altair
- python314Packages.altair.dist
- python314Packages.backtesting
- python314Packages.backtesting.dist
- python314Packages.bokeh
- python314Packages.bokeh.dist
- python314Packages.coiled
- python314Packages.coiled.dist
- python314Packages.extra-streamlit-components
- python314Packages.extra-streamlit-components.dist
- python314Packages.formulaic
- python314Packages.formulaic.dist
- python314Packages.great-tables
- python314Packages.great-tables.dist
- python314Packages.heudiconv
- python314Packages.heudiconv.dist
- python314Packages.jupysql
- python314Packages.jupysql-plugin
- python314Packages.jupysql-plugin.dist
- python314Packages.jupysql.dist
- python314Packages.layoutparser
- python314Packages.layoutparser.dist
- python314Packages.lifelines
- python314Packages.lifelines.dist
- python314Packages.livelossplot
- python314Packages.livelossplot.dist
- python314Packages.narwhals
- python314Packages.narwhals.dist
- python314Packages.nipype
- python314Packages.nipype.dist
- python314Packages.pandantic
- python314Packages.pandantic.dist
- python314Packages.pandas-stubs
- python314Packages.pandas-stubs.dist
- python314Packages.pdfplumber
- python314Packages.pdfplumber.dist
- python314Packages.ploomber-core
- python314Packages.ploomber-core.dist
- python314Packages.pybids
- python314Packages.pybids.dist
- python314Packages.pyreadstat
- python314Packages.pyreadstat.dist
- python314Packages.pyspark
- python314Packages.pyspark.dist
- python314Packages.shiny
- python314Packages.shiny.dist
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
- python314Packages.vega
- python314Packages.vega.dist
- tocpdf
- tocpdf.dist

---

Error logs: `x86_64-linux`

marimo
<pre>Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/w9kdy6p1v804l5z1kgpvyr7imy2m3bby-marimo-0.19.4.tar.gz
source root is marimo-0.19.4
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;marimo-0.19.4/pyproject.toml&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/69j73zfr6z94mkqlgg3hya8vhwsirpb0-uv-build.patch
patching file pyproject.toml
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file pyproject.toml.rej</pre>

python313Packages.arviz
<pre>FAILED arviz/tests/base_tests/test_diagnostics.py::TestDiagnostics::test_deterministic - TypeError: only 0-dimensional arrays can be converted to Python scalars
FAILED arviz/tests/base_tests/test_diagnostics.py::TestDiagnostics::test_mcse_array[sd] - TypeError: only 0-dimensional arrays can be converted to Python scalars
FAILED arviz/tests/base_tests/test_diagnostics.py::TestDiagnostics::test_mcse_dataset[None-sd] - TypeError: only 0-dimensional arrays can be converted to Python scalars
FAILED arviz/tests/base_tests/test_diagnostics.py::TestDiagnostics::test_mcse_dataset[mu-sd] - TypeError: only 0-dimensional arrays can be converted to Python scalars
FAILED arviz/tests/base_tests/test_diagnostics.py::TestDiagnostics::test_mcse_dataset[var_names2-sd] - TypeError: only 0-dimensional arrays can be converted to Python scalars
FAILED arviz/tests/base_tests/test_diagnostics.py::TestDiagnostics::test_mcse_nan[False-4-None-sd] - TypeError: only 0-dimensional arrays can be converted to Python scalars
FAILED arviz/tests/base_tests/test_diagnostics.py::TestDiagnostics::test_mcse_nan[False-4-1-sd] - TypeError: only 0-dimensional arrays can be converted to Python scalars
FAILED arviz/tests/base_tests/test_diagnostics.py::TestDiagnostics::test_mcse_nan[False-4-2-sd] - TypeError: only 0-dimensional arrays can be converted to Python scalars
FAILED arviz/tests/base_tests/test_diagnostics.py::TestDiagnostics::test_multichain_summary_array[None-4] - TypeError: only 0-dimensional arrays can be converted to Python scalars
FAILED arviz/tests/base_tests/test_diagnostics.py::TestDiagnostics::test_multichain_summary_array[None-100] - TypeError: only 0-dimensional arrays can be converted to Python scalars
FAILED arviz/tests/base_tests/test_diagnostics.py::TestDiagnostics::test_multichain_summary_array[1-4] - TypeError: only 0-dimensional arrays can be converted to Python scalars
FAILED arviz/tests/base_tests/test_diagnostics.py::TestDiagnostics::test_multichain_summary_array[1-100] - TypeError: only 0-dimensional arrays can be converted to Python scalars
FAILED arviz/tests/base_tests/test_diagnostics.py::TestDiagnostics::test_multichain_summary_array[2-4] - TypeError: only 0-dimensional arrays can be converted to Python scalars
FAILED arviz/tests/base_tests/test_diagnostics.py::TestDiagnostics::test_multichain_summary_array[2-100] - TypeError: only 0-dimensional arrays can be converted to Python scalars
FAILED arviz/tests/base_tests/test_diagnostics_numba.py::test_numba_mcse[sd] - TypeError: only 0-dimensional arrays can be converted to Python scalars
FAILED arviz/tests/base_tests/test_plots_bokeh.py::test_plot_mcse[kwargs5] - TypeError: only 0-dimensional arrays can be converted to Python scalars
FAILED arviz/tests/base_tests/test_plots_bokeh.py::test_plot_mcse[kwargs6] - TypeError: only 0-dimensional arrays can be converted to Python scalars
FAILED arviz/tests/base_tests/test_plots_matplotlib.py::test_plot_mcse[kwargs5] - TypeError: only 0-dimensional arrays can be converted to Python scalars
FAILED arviz/tests/base_tests/test_plots_matplotlib.py::test_plot_mcse[kwargs6] - TypeError: only 0-dimensional arrays can be converted to Python scalars
=== 19 failed, 3775 passed, 25 skipped, 122 deselected in 420.01s (0:07:00) ====</pre>

python313Packages.gradio
<pre>js/multimodaltextbox -&gt; dist
js/core -&gt; dist
js/navbar -&gt; dist
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built gradio-6.5.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/gradio-6.5.1...OK
Repacking wheel as ./gradio-6.5.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
buildPhase completed in 5 minutes 16 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for gradio-6.5.1-py3-none-any.whl
  - tomlkit&lt;0.14.0,&gt;=0.12.0 not satisfied by version 0.14.0</pre>

python313Packages.linearmodels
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
unpacking source archive /nix/store/n8jdk31sbmy9v7dqm0vbg8szw4mvhskn-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/requirements.txt&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
substituteStream() in derivation python3.13-linearmodels-7.0: ERROR: pattern setuptools_scm\[toml\]\&gt;=8.0.0\,\&lt;9.0.0 doesn&#x27;t match anything in file &#x27;requirements.txt&#x27;</pre>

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
= 5 failed, 4088 passed, 4 skipped, 22 deselected, 29 xfailed, 8402 warnings in 365.40s (0:06:05) =</pre>

python313Packages.panel
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
/build/dist /build
Unpacking to: unpacked/panel-1.8.5...OK
Repacking wheel as ./panel-1.8.5-py3-none-any.whl...OK
/build
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for panel-1.8.5-py3-none-any.whl
  - linkify-it-py not installed
  - markdown-it-py not installed
  - mdit-py-plugins not installed</pre>

python313Packages.plotly
<pre>  Use of plotly.io.kaleido.scope.plotlyjs is deprecated and support will be removed after September 2025.
  Please use plotly.io.defaults.plotlyjs instead.

plotly/io/_kaleido.py:147
  /build/source/plotly/io/_kaleido.py:147: DeprecationWarning:

  Use of plotly.io.kaleido.scope.mathjax is deprecated and support will be removed after September 2025.
  Please use plotly.io.defaults.mathjax instead.

tests/test_io/test_to_from_plotly_json.py:112
  /build/source/tests/test_io/test_to_from_plotly_json.py:112: UserWarning:

  no explicit representation of timezones available for np.datetime64

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR plotly - pytest.PytestRemovedIn9Warning: The (path: py.path.local) argument is depre...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
================= 192 deselected, 8 warnings, 1 error in 5.39s =================</pre>

python313Packages.pyiceberg
<pre>        with pytest.raises(WaitingForLockException):
            catalog._wait_for_lock(&quot;db&quot;, &quot;tbl&quot;, lockid, catalog._client)
&gt;       assert catalog._client.check_lock.call_count == 5
E       AssertionError: assert 8 == 5
E        +  where 8 = &lt;MagicMock name=&#x27;mock.check_lock&#x27; id=&#x27;140730355168464&#x27;&gt;.call_count
E        +    where &lt;MagicMock name=&#x27;mock.check_lock&#x27; id=&#x27;140730355168464&#x27;&gt; = &lt;MagicMock id=&#x27;140730355167792&#x27;&gt;.check_lock
E        +      where &lt;MagicMock id=&#x27;140730355167792&#x27;&gt; = hive (&lt;class &#x27;pyiceberg.catalog.hive.HiveCatalog&#x27;&gt;)._client

tests/catalog/test_hive.py:1321: AssertionError
------------------------------ Captured log call -------------------------------
WARNING  pyiceberg.catalog.hive:hive.py:495 Wait on lock for db.tbl
WARNING  pyiceberg.catalog.hive:hive.py:495 Wait on lock for db.tbl
WARNING  pyiceberg.catalog.hive:hive.py:495 Wait on lock for db.tbl
WARNING  pyiceberg.catalog.hive:hive.py:495 Wait on lock for db.tbl
WARNING  pyiceberg.catalog.hive:hive.py:495 Wait on lock for db.tbl
WARNING  pyiceberg.catalog.hive:hive.py:495 Wait on lock for db.tbl
WARNING  pyiceberg.catalog.hive:hive.py:495 Wait on lock for db.tbl
=========================== short test summary info ============================
FAILED tests/catalog/test_hive.py::test_hive_wait_for_lock - AssertionError: assert 8 == 5
===== 1 failed, 3525 passed, 4 skipped, 95 deselected in 82.39s (0:01:22) ======</pre>

python313Packages.skops
<pre>collected 317 items / 1 error / 6 deselected / 2 skipped / 311 selected

==================================== ERRORS ====================================
_______________ ERROR collecting skops/io/tests/test_persist.py ________________
skops/io/tests/test_persist.py:152: in _tested_estimators
    estimators = construct_instances(Estimator)
                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
skops/utils/_fixes.py:28: in construct_instances
    return list(_construct_instances(estimator))
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/s18xdz4q705fms2d32zrswv2y5g73dwb-python3.13-scikit-learn-1.8.0/lib/python3.13/site-packages/sklearn/utils/_test_common/instance_generator.py:812: in _construct_instances
    est = Estimator(**params)
          ^^^^^^^^^^^^^^^^^^^
/nix/store/s18xdz4q705fms2d32zrswv2y5g73dwb-python3.13-scikit-learn-1.8.0/lib/python3.13/site-packages/sklearn/utils/deprecation.py:71: in wrapped
    warnings.warn(msg, category=FutureWarning)
E   FutureWarning: Class PassiveAggressiveClassifier is deprecated; this is deprecated in version 1.8 and will be removed in 1.10. Use `SGDClassifier(loss=&#x27;hinge&#x27;, penalty=None, learning_rate=&#x27;pa1&#x27;, eta0=1.0)` instead.
=========================== short test summary info ============================
ERROR skops/io/tests/test_persist.py - FutureWarning: Class PassiveAggressiveClassifier is deprecated; this is dep...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
================== 2 skipped, 6 deselected, 1 error in 3.44s ===================</pre>

python313Packages.templateflow
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Setting POETRY_DYNAMIC_VERSIONING_BYPASS to 25.1.1
Including all tracked files automatically
Setting POETRY_DYNAMIC_VERSIONING_BYPASS to 25.1.1
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built templateflow-25.1.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for templateflow-25.1.1-py3-none-any.whl
  - platformdirs not installed</pre>

python313Packages.tensorflow-datasets
<pre>    new_node = cls(

tensorflow_datasets/video/moving_sequence_test.py::MovingSequenceTest::test_images_as_moving_sequence
tensorflow_datasets/video/moving_sequence_test.py::MovingSequenceTest::test_images_as_moving_sequence
  /nix/store/drdlcnjl51yax7fpvm73mgki0838adyl-python3.13-gast-0.7.0/lib/python3.13/site-packages/gast/astn.py:23: DeprecationWarning: List.__init__ got an unexpected keyword argument &#x27;___pyct_anno&#x27;. Support for arbitrary keyword arguments is deprecated and will be removed in Python 3.15.
    new_node = cls(

tensorflow_datasets/video/moving_sequence_test.py::MovingSequenceTest::test_images_as_moving_sequence
  /nix/store/drdlcnjl51yax7fpvm73mgki0838adyl-python3.13-gast-0.7.0/lib/python3.13/site-packages/gast/astn.py:23: DeprecationWarning: UnaryOp.__init__ got an unexpected keyword argument &#x27;___pyct_anno&#x27;. Support for arbitrary keyword arguments is deprecated and will be removed in Python 3.15.
    new_node = cls(

tensorflow_datasets/core/utils/error_utils_test.py::test_default_empty_context_stack
  /nix/store/lkl47vib5c59aimgz9f8ryqnpl8i8bqb-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/raises.py:622: PytestWarning: matching against an empty string will *always* pass. If you want to check for an empty message you need to pass &#x27;^$&#x27;. If you don&#x27;t want to match you should pass `None` or leave out the parameter.
    super().__init__(match=match, check=check)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tensorflow_datasets/testing/fake_data_generation/smallnorb_test.py::SmallnorbTest::test_write_and_read_int32 - TypeError: only 0-dimensional arrays can be converted to Python scalars
FAILED tensorflow_datasets/testing/fake_data_generation/smallnorb_test.py::SmallnorbTest::test_write_and_read_uint8 - TypeError: only 0-dimensional arrays can be converted to Python scalars
==== 2 failed, 3338 passed, 588 skipped, 592 warnings in 120.74s (0:02:00) =====</pre>

python313Packages.unstructured-inference
<pre>adding &#x27;unstructured_inference/models/base.py&#x27;
adding &#x27;unstructured_inference/models/detectron2onnx.py&#x27;
adding &#x27;unstructured_inference/models/eval.py&#x27;
adding &#x27;unstructured_inference/models/table_postprocess.py&#x27;
adding &#x27;unstructured_inference/models/tables.py&#x27;
adding &#x27;unstructured_inference/models/unstructuredmodel.py&#x27;
adding &#x27;unstructured_inference/models/yolox.py&#x27;
adding &#x27;unstructured_inference-1.1.7.dist-info/METADATA&#x27;
adding &#x27;unstructured_inference-1.1.7.dist-info/WHEEL&#x27;
adding &#x27;unstructured_inference-1.1.7.dist-info/top_level.txt&#x27;
adding &#x27;unstructured_inference-1.1.7.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built unstructured_inference-1.1.7-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for unstructured_inference-1.1.7-py3-none-any.whl
  - opencv-python&gt;=4.13.0.90 not satisfied by version 4.13.0</pre>

python314Packages.gradio
<pre>js/multimodaltextbox -&gt; dist
js/core -&gt; dist
js/navbar -&gt; dist
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built gradio-6.5.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/gradio-6.5.1...OK
Repacking wheel as ./gradio-6.5.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
buildPhase completed in 4 minutes 49 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for gradio-6.5.1-py3-none-any.whl
  - tomlkit&lt;0.14.0,&gt;=0.12.0 not satisfied by version 0.14.0</pre>

python314Packages.linearmodels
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
unpacking source archive /nix/store/n8jdk31sbmy9v7dqm0vbg8szw4mvhskn-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/requirements.txt&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
substituteStream() in derivation python3.14-linearmodels-7.0: ERROR: pattern setuptools_scm\[toml\]\&gt;=8.0.0\,\&lt;9.0.0 doesn&#x27;t match anything in file &#x27;requirements.txt&#x27;</pre>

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
= 5 failed, 4088 passed, 4 skipped, 22 deselected, 29 xfailed, 8400 warnings in 356.84s (0:05:56) =</pre>

python314Packages.plotly
<pre>  Use of plotly.io.kaleido.scope.plotlyjs is deprecated and support will be removed after September 2025.
  Please use plotly.io.defaults.plotlyjs instead.

plotly/io/_kaleido.py:147
  /build/source/plotly/io/_kaleido.py:147: DeprecationWarning:

  Use of plotly.io.kaleido.scope.mathjax is deprecated and support will be removed after September 2025.
  Please use plotly.io.defaults.mathjax instead.

tests/test_io/test_to_from_plotly_json.py:112
  /build/source/tests/test_io/test_to_from_plotly_json.py:112: UserWarning:

  no explicit representation of timezones available for np.datetime64

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR plotly - pytest.PytestRemovedIn9Warning: The (path: py.path.local) argument is depre...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
================= 192 deselected, 8 warnings, 1 error in 5.49s =================</pre>

python314Packages.skops
<pre>collected 317 items / 1 error / 6 deselected / 2 skipped / 311 selected

==================================== ERRORS ====================================
_______________ ERROR collecting skops/io/tests/test_persist.py ________________
skops/io/tests/test_persist.py:152: in _tested_estimators
    estimators = construct_instances(Estimator)
                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
skops/utils/_fixes.py:28: in construct_instances
    return list(_construct_instances(estimator))
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/ixaqkwpwrz9pzkmlgkg9qb4g86lrvjdw-python3.14-scikit-learn-1.8.0/lib/python3.14/site-packages/sklearn/utils/_test_common/instance_generator.py:812: in _construct_instances
    est = Estimator(**params)
          ^^^^^^^^^^^^^^^^^^^
/nix/store/ixaqkwpwrz9pzkmlgkg9qb4g86lrvjdw-python3.14-scikit-learn-1.8.0/lib/python3.14/site-packages/sklearn/utils/deprecation.py:71: in wrapped
    warnings.warn(msg, category=FutureWarning)
E   FutureWarning: Class PassiveAggressiveClassifier is deprecated; this is deprecated in version 1.8 and will be removed in 1.10. Use `SGDClassifier(loss=&#x27;hinge&#x27;, penalty=None, learning_rate=&#x27;pa1&#x27;, eta0=1.0)` instead.
=========================== short test summary info ============================
ERROR skops/io/tests/test_persist.py - FutureWarning: Class PassiveAggressiveClassifier is deprecated; this is dep...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
================== 2 skipped, 6 deselected, 1 error in 3.57s ===================</pre>
