From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.{choreographer,kaleido,plotly}: updates
Date: Tue, 03 Nov 2026 23:19:01 +0000
Message-ID: <575385.c6617978867@nixpkgs.nixlore.dev>
In-Reply-To: <575385@nixpkgs.nixlore.dev>
References: <575385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575385#issuecomment-6617978867
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575385`
Commit: `35fa4f22b66d79955e0f1c0c932531a98d5ea8b7`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- checkov

  ❌ 54 packages failed to build:

- heretic
- multiqc
- mobsf
- python313Packages.heretic-llm
- python313Packages.hvplot
- python313Packages.intake
- python313Packages.fastai
- python313Packages.cltk
- python313Packages.argostranslate
- python313Packages.kokoro
- python313Packages.llama-cloud
- python313Packages.llama-index-embeddings-google-genai
- python313Packages.llama-index-core
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-legacy
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-cli
- python313Packages.llama-index
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-readers-docling
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-index-readers-database
- python313Packages.argos-translate-files
- python313Packages.libretranslate
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.pysbd
- python313Packages.reflex
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-lookups-data
- python313Packages.spacy-transformers
- python313Packages.translatehtml
- python313Packages.textacy
- python313Packages.llama-index-vector-stores-google
- python314Packages.heretic-llm
- python313Packages.textnets
- python314Packages.hvplot
- python314Packages.intake

  ✅ 172 packages built:

- hp2p
- deeptools
- cve-bin-tool
- jadx
- apkleaks
- owocr
- newelle
- prowler
- flatten-references-graph
- das
- meshtastic
- paperless-ngx
- libretranslate
- contact
- python313Packages.choreographer
- alpaca
- python313Packages.catboost
- python313Packages.dash-bootstrap-components
- python313Packages.dash-bootstrap-templates
- python313Packages.dash
- python313Packages.arviz-plots
- python313Packages.arviz
- python313Packages.corner
- python313Packages.bambi
- python313Packages.amd-quark
- python313Packages.bumps
- python313Packages.codecarbon
- python313Packages.experiment-utilities
- python313Packages.itables
- python313Packages.compressai
- python313Packages.kaleido
- python313Packages.ax-platform
- python313Packages.fireworks-ai
- python313Packages.lida
- python313Packages.igraph
- python313Packages.explorerscript
- python313Packages.energyflow
- python313Packages.langchain-fireworks
- python313Packages.iplotx
- python313Packages.kmapper
- python313Packages.niaarm
- python313Packages.optuna
- python313Packages.plotly
- python313Packages.pymc
- python313Packages.pymoo
- python313Packages.optuna-dashboard
- python313Packages.k-diffusion
- python313Packages.neurokit2
- python313Packages.skytemple-dtef
- python313Packages.skytemple-files
- python313Packages.spacy-loggers
- python313Packages.plopp
- python313Packages.pyannote-pipeline
- python313Packages.meshtastic
- python313Packages.tcia-utils
- python313Packages.sphinx-gallery
- python313Packages.sasmodels
- python313Packages.scippneutron
- python313Packages.wandb
- python313Packages.nutpie
- python313Packages.pytorch-bench
- python314Packages.argos-translate-files
- python314Packages.argostranslate
- python314Packages.arviz-plots
- python314Packages.amd-quark
- python314Packages.bumps
- python314Packages.choreographer
- python313Packages.pyannote-audio
- python313Packages.whisperx
- python313Packages.torchtitan
- python314Packages.arviz
- python314Packages.dash
- python314Packages.corner
- python314Packages.dash-bootstrap-components
- python314Packages.dash-bootstrap-templates
- python314Packages.explorerscript
- python313Packages.skrl
- python314Packages.experiment-utilities
- python314Packages.compressai
- python313Packages.syne-tune
- python313Packages.synergy
- python314Packages.igraph
- python314Packages.iplotx
- python314Packages.itables
- python314Packages.kaleido
- python314Packages.k-diffusion
- python314Packages.kmapper
- python314Packages.catboost
- python314Packages.leidenalg
- python314Packages.fireworks-ai
- python314Packages.kokoro
- python314Packages.codecarbon
- python314Packages.cltk
- python313Packages.scikit-tda
- python314Packages.llama-index-core
- python314Packages.fastai
- python314Packages.langchain-fireworks
- python314Packages.llama-index-embeddings-ollama
- python314Packages.llama-index-embeddings-openai-like
- python314Packages.libretranslate
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llama-index-embeddings-openai
- python314Packages.llama-index-cli
- python314Packages.llama-index-llms-openai
- python314Packages.llama-index-llms-ollama
- python314Packages.llama-index-llms-openai-like
- python314Packages.llama-index
- python314Packages.llama-index-node-parser-docling
- python314Packages.llama-index-readers-file
- python314Packages.lida
- python314Packages.llama-index-readers-docling
- python314Packages.llama-index-readers-twitter
- python314Packages.llama-index-readers-txtai
- python314Packages.llama-index-readers-weather
- python314Packages.llama-index-vector-stores-faiss
- python314Packages.llama-index-vector-stores-google
- python314Packages.llama-index-vector-stores-milvus
- python313Packages.leidenalg
- python314Packages.llama-index-vector-stores-chroma
- python314Packages.neurokit2
- python314Packages.niaarm
- python314Packages.optuna
- python314Packages.llama-index-legacy
- python314Packages.plotly
- python314Packages.llama-index-graph-stores-neptune
- python314Packages.llama-index-vector-stores-qdrant
- python313Packages.skytemple-ssb-debugger
- python314Packages.pymc
- python314Packages.pysbd
- python314Packages.llama-index-readers-s3
- python314Packages.pymoo
- python314Packages.sasmodels
- python314Packages.scikit-tda
- python314Packages.llama-index-graph-stores-neo4j
- python314Packages.llama-index-vector-stores-postgres
- python314Packages.llama-index-embeddings-google-genai
- python314Packages.llama-index-readers-database
- python314Packages.pytorch-bench
- python314Packages.spacy-curated-transformers
- python314Packages.spacy-loggers
- python314Packages.spacy-lookups-data
- python314Packages.spacy-transformers
- python314Packages.skrl
- python314Packages.synergy
- python314Packages.tcia-utils
- python314Packages.spacy
- python314Packages.textacy
- python314Packages.textnets
- python314Packages.meshtastic
- python314Packages.translatehtml
- python314Packages.wandb
- quark-engine
- python314Packages.llama-index-readers-json
- python314Packages.plopp
- python314Packages.scippneutron
- sphinx-gallery
- python314Packages.sphinx-gallery
- python314Packages.pyannote-pipeline
- theharvester
- python314Packages.skytemple-files
- python314Packages.skytemple-dtef
- python314Packages.skytemple-ssb-debugger
- skytemple
- sptk
- python314Packages.pyannote-audio
- python314Packages.whisperx
- whisperx
- strictdoc
- python314Packages.reflex
- python314Packages.torchtitan
- sasview
- whisper-ctranslate2

---

Error logs: `x86_64-linux`

heretic
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built heretic_llm-1.4.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/heretic_llm-1.4.0...OK
Repacking wheel as ./heretic_llm-1.4.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for heretic_llm-1.4.0-py3-none-any.whl
  - optuna~=4.7 not satisfied by version 5.0.0</pre>

multiqc
<pre>adding &#x27;multiqc/utils/material_icons/mdi-violin.svg&#x27;
adding &#x27;multiqc/utils/material_icons/mdi-warning.svg&#x27;
adding &#x27;multiqc/utils/material_icons/mdi-weather-night.svg&#x27;
adding &#x27;multiqc/utils/material_icons/mdi-weather-sunny.svg&#x27;
adding &#x27;multiqc/utils/material_icons/mdi-youtube.svg&#x27;
adding &#x27;multiqc-1.35.dist-info/licenses/LICENSE&#x27;
adding &#x27;multiqc-1.35.dist-info/METADATA&#x27;
adding &#x27;multiqc-1.35.dist-info/WHEEL&#x27;
adding &#x27;multiqc-1.35.dist-info/entry_points.txt&#x27;
adding &#x27;multiqc-1.35.dist-info/top_level.txt&#x27;
adding &#x27;multiqc-1.35.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built multiqc-1.35-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for multiqc-1.35-py3-none-any.whl
  - kaleido==0.2.1 not satisfied by version 1.5.0</pre>

python313Packages.reflex
<pre>  Please convert to a list or tuple.
  See https://docs.pytest.org/en/stable/deprecations.html#parametrize-iterators
    metafunc.parametrize(*marker.args, **marker.kwargs, _param_mark=marker)

../../nix/store/wgqd388m45gyv06jbf9r6ia2diqc5pzw-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/python.py:124
  /nix/store/wgqd388m45gyv06jbf9r6ia2diqc5pzw-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/python.py:124: PytestRemovedIn10Warning: Passing a non-Collection iterable to parametrize is deprecated.
  Test: tests/units/test_var.py::test_str, argvalues type: zip
  Please convert to a list or tuple.
  See https://docs.pytest.org/en/stable/deprecations.html#parametrize-iterators
    metafunc.parametrize(*marker.args, **marker.kwargs, _param_mark=marker)

tests/units/reflex_base/utils/pyi_generator/test_regression.py: 8 warnings
tests/units/test_app.py: 2 warnings
  /nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/lib/python3.13/multiprocessing/popen_fork.py:73: DeprecationWarning: This process (pid=801) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/units/test_app.py::test_write_stateful_pages_marker_closes_descriptor_on_open_failure - Failed: DID NOT RAISE OSError
= 1 failed, 9283 passed, 106 skipped, 49 deselected, 5 xfailed, 269 warnings in 52.31s =</pre>

python313Packages.spacy
<pre>lib/python3.13/site-packages/spacy/tests/pipeline/test_entity_ruler.py::test_entity_ruler_multiprocessing[entity_ruler-1]
lib/python3.13/site-packages/spacy/tests/pipeline/test_entity_ruler.py::test_entity_ruler_multiprocessing[entity_ruler-1]
lib/python3.13/site-packages/spacy/tests/pipeline/test_entity_ruler.py::test_entity_ruler_multiprocessing[future_entity_ruler-1]
lib/python3.13/site-packages/spacy/tests/pipeline/test_entity_ruler.py::test_entity_ruler_multiprocessing[future_entity_ruler-1]
  /nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/lib/python3.13/multiprocessing/popen_fork.py:73: DeprecationWarning: This process (pid=5899) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

lib/python3.13/site-packages/spacy/tests/pipeline/test_span_ruler.py::test_span_ruler_multiprocessing[1]
lib/python3.13/site-packages/spacy/tests/pipeline/test_span_ruler.py::test_span_ruler_multiprocessing[1]
  /nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/lib/python3.13/multiprocessing/popen_fork.py:73: DeprecationWarning: This process (pid=5914) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

lib/python3.13/site-packages/spacy/tests/test_language.py: 26 warnings
  /nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/lib/python3.13/multiprocessing/popen_fork.py:73: DeprecationWarning: This process (pid=5921) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED lib/python3.13/site-packages/spacy/tests/pipeline/test_entity_linker.py::test_overfitting_IO_with_ner - assert 0.0 &gt; 0
= 1 failed, 3588 passed, 565 skipped, 24 xfailed, 7 xpassed, 2146 warnings in 31.26s =</pre>
