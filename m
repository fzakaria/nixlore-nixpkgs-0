From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.plotly: 6.5.2 -> 6.6.0
Date: Fri, 06 Mar 2026 04:54:22 +0000
Message-ID: <497066.c4009566360@nixpkgs.nixlore.dev>
In-Reply-To: <497066@nixpkgs.nixlore.dev>
References: <497066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497066#issuecomment-4009566360
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 497066`
Commit: `4bed11bd2e951e38be308db661f298393d9dfcbb`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- picosnitch
- picosnitch.dist

  :x: 48 packages failed to build:

- python313Packages.bambi
- python313Packages.bambi.dist
- python313Packages.energyflow
- python313Packages.energyflow.dist
- python313Packages.experiment-utilities
- python313Packages.experiment-utilities.dist
- python313Packages.hvplot
- python313Packages.hvplot.dist
- python313Packages.intake
- python313Packages.intake.dist
- python313Packages.kmapper
- python313Packages.kmapper.dist
- python313Packages.optuna-dashboard
- python313Packages.optuna-dashboard.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python313Packages.scikit-tda
- python313Packages.scikit-tda.dist
- python313Packages.skytemple-dtef
- python313Packages.skytemple-dtef.dist
- python313Packages.skytemple-files
- python313Packages.skytemple-files.dist
- python313Packages.skytemple-ssb-debugger
- python313Packages.skytemple-ssb-debugger.dist
- python314Packages.experiment-utilities
- python314Packages.experiment-utilities.dist
- python314Packages.hvplot
- python314Packages.hvplot.dist
- python314Packages.intake
- python314Packages.intake.dist
- python314Packages.kmapper
- python314Packages.kmapper.dist
- python314Packages.reflex
- python314Packages.reflex-chakra
- python314Packages.reflex-chakra.dist
- python314Packages.reflex.dist
- python314Packages.scikit-tda
- python314Packages.scikit-tda.dist
- python314Packages.skytemple-dtef
- python314Packages.skytemple-dtef.dist
- python314Packages.skytemple-files
- python314Packages.skytemple-files.dist
- python314Packages.skytemple-ssb-debugger
- python314Packages.skytemple-ssb-debugger.dist
- skytemple
- skytemple.dist

  :white_check_mark: 233 packages built:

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
- python313Packages.arviz-plots
- python313Packages.arviz-plots.dist
- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python313Packages.bumps
- python313Packages.bumps.dist
- python313Packages.chart-studio
- python313Packages.chart-studio.dist
- python313Packages.cltk
- python313Packages.cltk.dist
- python313Packages.compressai
- python313Packages.compressai.dist
- python313Packages.dash
- python313Packages.dash-bootstrap-components
- python313Packages.dash-bootstrap-components.dist
- python313Packages.dash-bootstrap-templates
- python313Packages.dash-bootstrap-templates.dist
- python313Packages.dash.dist
- python313Packages.explorerscript
- python313Packages.explorerscript.dist
- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.igraph
- python313Packages.igraph.dist
- python313Packages.iplotx
- python313Packages.iplotx.dist
- python313Packages.itables
- python313Packages.itables.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.kokoro
- python313Packages.kokoro.dist
- python313Packages.leidenalg
- python313Packages.leidenalg.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.lida
- python313Packages.lida.dist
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
- python313Packages.neurokit2
- python313Packages.neurokit2.dist
- python313Packages.niaarm
- python313Packages.niaarm.dist
- python313Packages.optuna
- python313Packages.optuna.dist
- python313Packages.plopp
- python313Packages.plopp.dist
- python313Packages.plotly
- python313Packages.plotly.dist
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
- python313Packages.pymoo
- python313Packages.pymoo.dist
- python313Packages.sasmodels
- python313Packages.sasmodels.dist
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
- python313Packages.synergy
- python313Packages.synergy.dist
- python313Packages.textacy
- python313Packages.textacy.dist
- python313Packages.textnets
- python313Packages.textnets.dist
- python313Packages.translatehtml
- python313Packages.translatehtml.dist
- python313Packages.wandb
- python313Packages.wandb.dist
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
- python314Packages.explorerscript
- python314Packages.explorerscript.dist
- python314Packages.igraph
- python314Packages.igraph.dist
- python314Packages.iplotx
- python314Packages.iplotx.dist
- python314Packages.itables
- python314Packages.itables.dist
- python314Packages.k-diffusion
- python314Packages.k-diffusion.dist
- python314Packages.leidenalg
- python314Packages.leidenalg.dist
- python314Packages.lida
- python314Packages.lida.dist
- python314Packages.meshtastic
- python314Packages.meshtastic.dist
- python314Packages.neurokit2
- python314Packages.neurokit2.dist
- python314Packages.niaarm
- python314Packages.niaarm.dist
- python314Packages.plopp
- python314Packages.plopp.dist
- python314Packages.plotly
- python314Packages.plotly.dist
- python314Packages.sasmodels
- python314Packages.sasmodels.dist
- python314Packages.spacy-loggers
- python314Packages.spacy-loggers.dist
- python314Packages.synergy
- python314Packages.synergy.dist
- python314Packages.wandb
- python314Packages.wandb.dist
- quark-engine
- quark-engine.dist
- sasview
- sasview.dist
- sptk
- strictdoc
- strictdoc.dist
- theharvester
- theharvester.dist
- tts
- tts.dist

---

Error logs: `x86_64-linux`

python313Packages.experiment-utilities
<pre>tests/data/test_selection.py::test_incomplete_repetition_data
  /build/source/exputils/data/selection.py:191: UserWarning: Data &#x27;rep_values&#x27; for repetition 0 of experiment &#x27;exp0&#x27; does not exist.
    warnings.warn(&#x27;Data {!r} for repetition {!r} of experiment {!r} does not exist.&#x27;.format(datasource, rep_id, experiment_id))

tests/data/test_selection.py::test_incomplete_repetition_data
  /build/source/exputils/data/selection.py:191: UserWarning: Data &#x27;rep_values&#x27; for repetition 1 of experiment &#x27;exp0&#x27; does not exist.
    warnings.warn(&#x27;Data {!r} for repetition {!r} of experiment {!r} does not exist.&#x27;.format(datasource, rep_id, experiment_id))

tests/data/test_selection.py::test_incomplete_repetition_data
  /build/source/exputils/data/selection.py:191: UserWarning: Data &#x27;rep_values_3&#x27; for repetition 0 of experiment &#x27;exp0&#x27; does not exist.
    warnings.warn(&#x27;Data {!r} for repetition {!r} of experiment {!r} does not exist.&#x27;.format(datasource, rep_id, experiment_id))

tests/data/test_selection.py::test_incomplete_repetition_data
  /build/source/exputils/data/selection.py:191: UserWarning: Data &#x27;rep_values_3&#x27; for repetition 1 of experiment &#x27;exp0&#x27; does not exist.
    warnings.warn(&#x27;Data {!r} for repetition {!r} of experiment {!r} does not exist.&#x27;.format(datasource, rep_id, experiment_id))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/data/test_selection.py::test_different_datatypes - ValueError: setting an array element with a sequence.
=========== 1 failed, 43 passed, 5 deselected, 23 warnings in 31.97s ===========</pre>

python313Packages.kmapper
<pre>  /build/source/kmapper/kmapper.py:994: UserWarning: Unknown estimator type for: Lasso()
    warnings.warn(&quot;Unknown estimator type for: %s&quot; % (model))

test/test_mapper.py::TestLens::test_tuple_projection_fit
  /build/source/kmapper/kmapper.py:1013: UserWarning: Unknown estimator type for: Lasso()
    warnings.warn(&quot;Unknown estimator type for: %s&quot; % (model))

test/test_visuals.py::TestVisualHelpers::test_visualize_graph_with_cluster_stats_above_below
test/test_visuals.py::TestVisualHelpers::test_visualize_graph_with_cluster_stats_above_below
test/test_visuals.py::TestVisualHelpers::test_cluster_stats_above
test/test_visuals.py::TestVisualHelpers::test_cluster_stats_below
test/test_visuals.py::TestVisualHelpers::test_cluster_stats_with_no_names
  /build/source/kmapper/visuals.py:414: RuntimeWarning: invalid value encountered in divide
    std_m = np.sqrt((cluster_X_mean - X_mean) ** 2) / X_std

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_mapper.py::TestLens::test_tuple_projection - UnboundLocalError: cannot access local variable &#x27;X_blend&#x27; where it is not a...
FAILED test/test_mapper.py::TestLens::test_tuple_projection_fit - UnboundLocalError: cannot access local variable &#x27;X_blend&#x27; where it is not a...
================== 2 failed, 100 passed, 7 warnings in 2.61s ===================</pre>

python313Packages.optuna-dashboard
<pre>optuna_dashboard/llm/openai.py:3: in &lt;module&gt;
    import openai
E   ModuleNotFoundError: No module named &#x27;openai&#x27;
=============================== warnings summary ===============================
../../nix/store/w0cknazrnn0mx23r7b87sgcfi85yrjx1-python3.13-torch-2.10.0/lib/python3.13/site-packages/torch/jit/_script.py:1480
../../nix/store/w0cknazrnn0mx23r7b87sgcfi85yrjx1-python3.13-torch-2.10.0/lib/python3.13/site-packages/torch/jit/_script.py:1480
../../nix/store/w0cknazrnn0mx23r7b87sgcfi85yrjx1-python3.13-torch-2.10.0/lib/python3.13/site-packages/torch/jit/_script.py:1480
../../nix/store/w0cknazrnn0mx23r7b87sgcfi85yrjx1-python3.13-torch-2.10.0/lib/python3.13/site-packages/torch/jit/_script.py:1480
../../nix/store/w0cknazrnn0mx23r7b87sgcfi85yrjx1-python3.13-torch-2.10.0/lib/python3.13/site-packages/torch/jit/_script.py:1480
../../nix/store/w0cknazrnn0mx23r7b87sgcfi85yrjx1-python3.13-torch-2.10.0/lib/python3.13/site-packages/torch/jit/_script.py:1480
../../nix/store/w0cknazrnn0mx23r7b87sgcfi85yrjx1-python3.13-torch-2.10.0/lib/python3.13/site-packages/torch/jit/_script.py:1480
  /nix/store/w0cknazrnn0mx23r7b87sgcfi85yrjx1-python3.13-torch-2.10.0/lib/python3.13/site-packages/torch/jit/_script.py:1480: DeprecationWarning: `torch.jit.script` is deprecated. Please switch to `torch.compile` or `torch.export`.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR python_tests/llm/test_openai_provider.py
ERROR python_tests/test_config.py
!!!!!!!!!!!!!!!!!!! Interrupted: 2 errors during collection !!!!!!!!!!!!!!!!!!!!
======================== 7 warnings, 2 errors in 3.44s =========================</pre>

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

python314Packages.experiment-utilities
<pre>tests/data/test_selection.py::test_incomplete_repetition_data
  /build/source/exputils/data/selection.py:191: UserWarning: Data &#x27;rep_values&#x27; for repetition 0 of experiment &#x27;exp0&#x27; does not exist.
    warnings.warn(&#x27;Data {!r} for repetition {!r} of experiment {!r} does not exist.&#x27;.format(datasource, rep_id, experiment_id))

tests/data/test_selection.py::test_incomplete_repetition_data
  /build/source/exputils/data/selection.py:191: UserWarning: Data &#x27;rep_values&#x27; for repetition 1 of experiment &#x27;exp0&#x27; does not exist.
    warnings.warn(&#x27;Data {!r} for repetition {!r} of experiment {!r} does not exist.&#x27;.format(datasource, rep_id, experiment_id))

tests/data/test_selection.py::test_incomplete_repetition_data
  /build/source/exputils/data/selection.py:191: UserWarning: Data &#x27;rep_values_3&#x27; for repetition 0 of experiment &#x27;exp0&#x27; does not exist.
    warnings.warn(&#x27;Data {!r} for repetition {!r} of experiment {!r} does not exist.&#x27;.format(datasource, rep_id, experiment_id))

tests/data/test_selection.py::test_incomplete_repetition_data
  /build/source/exputils/data/selection.py:191: UserWarning: Data &#x27;rep_values_3&#x27; for repetition 1 of experiment &#x27;exp0&#x27; does not exist.
    warnings.warn(&#x27;Data {!r} for repetition {!r} of experiment {!r} does not exist.&#x27;.format(datasource, rep_id, experiment_id))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/data/test_selection.py::test_different_datatypes - ValueError: setting an array element with a sequence.
=========== 1 failed, 43 passed, 5 deselected, 23 warnings in 27.55s ===========</pre>

python314Packages.kmapper
<pre>  /build/source/kmapper/kmapper.py:994: UserWarning: Unknown estimator type for: Lasso()
    warnings.warn(&quot;Unknown estimator type for: %s&quot; % (model))

test/test_mapper.py::TestLens::test_tuple_projection_fit
  /build/source/kmapper/kmapper.py:1013: UserWarning: Unknown estimator type for: Lasso()
    warnings.warn(&quot;Unknown estimator type for: %s&quot; % (model))

test/test_visuals.py::TestVisualHelpers::test_visualize_graph_with_cluster_stats_above_below
test/test_visuals.py::TestVisualHelpers::test_visualize_graph_with_cluster_stats_above_below
test/test_visuals.py::TestVisualHelpers::test_cluster_stats_above
test/test_visuals.py::TestVisualHelpers::test_cluster_stats_below
test/test_visuals.py::TestVisualHelpers::test_cluster_stats_with_no_names
  /build/source/kmapper/visuals.py:414: RuntimeWarning: invalid value encountered in divide
    std_m = np.sqrt((cluster_X_mean - X_mean) ** 2) / X_std

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_mapper.py::TestLens::test_tuple_projection - UnboundLocalError: cannot access local variable &#x27;X_blend&#x27; where it is not a...
FAILED test/test_mapper.py::TestLens::test_tuple_projection_fit - UnboundLocalError: cannot access local variable &#x27;X_blend&#x27; where it is not a...
================== 2 failed, 100 passed, 7 warnings in 2.92s ===================</pre>
