From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] huggingface: update
Date: Tue, 04 Aug 2026 07:17:02 +0000
Message-ID: <517274.c5175806217@nixpkgs.nixlore.dev>
In-Reply-To: <517274@nixpkgs.nixlore.dev>
References: <517274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517274#issuecomment-5175806217
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 517274`
Commit: `276207e415ce9da4a5b94d2cdd95aede2af4ff42`

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- python313Packages.kserve
- python313Packages.torchrl
- python313Packages.vllm

  :x: 25 packages failed to build:

- babeldoc
- owocr
- python313Packages.clu
- python313Packages.crawl4ai
- python313Packages.deepsearch-toolkit
- python313Packages.dm-sonnet
- python313Packages.docling-core
- python313Packages.docling-ibm-models
- python313Packages.llama-index-node-parser-docling
- python313Packages.tensorflow-datasets
- python313Packages.tinygrad
- python313Packages.torchtitan
- python313Packages.unsloth
- python313Packages.unsloth-zoo
- python314Packages.crawl4ai
- python314Packages.deepsearch-toolkit
- python314Packages.docling-core
- python314Packages.docling-ibm-models
- python314Packages.llama-index-node-parser-docling
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.torchtitan
- seagoat
- vectorcode
- vimPlugins.vectorcode-nvim

  :white_check_mark: 306 packages built:

- adscan
- aider-chat
- aider-chat-full
- aider-chat-with-bedrock
- aider-chat-with-browser
- aider-chat-with-help
- aider-chat-with-playwright
- alpaca
- cai
- convertx
- crewai
- datatrove
- exo
- frigate
- gpt-cli
- heretic
- hns
- immich-machine-learning
- lacus
- libretranslate
- litellm
- markitdown
- markitdown-mcp
- mokuro
- music-assistant
- newelle
- obliteratus
- open-webui
- paperless-ngx
- pocket-tts
- python313Packages.accelerate
- python313Packages.amd-quark
- python313Packages.argilla
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.banks
- python313Packages.chromadb
- python313Packages.cleanlab
- python313Packages.cleanvision
- python313Packages.cltk
- python313Packages.cohere
- python313Packages.colbert-ai
- python313Packages.compressed-tensors
- python313Packages.crewai
- python313Packages.ctranslate2
- python313Packages.curated-transformers
- python313Packages.daft
- python313Packages.datasets
- python313Packages.datasets_3
- python313Packages.diffusers
- python313Packages.effdet
- python313Packages.emmiai-noether
- python313Packages.evaluate
- python313Packages.executorch
- python313Packages.fastembed
- python313Packages.faster-whisper
- python313Packages.fireworks-ai
- python313Packages.flash-linear-attention
- python313Packages.flyingsquid
- python313Packages.gliner
- python313Packages.gradio
- python313Packages.gradio-client
- python313Packages.gradio-pdf
- python313Packages.guidance
- python313Packages.heretic-llm
- python313Packages.hf-gradio
- python313Packages.hf-xet
- python313Packages.huggingface-hub
- python313Packages.huggingface-hub_0
- python313Packages.k-diffusion
- python313Packages.kagglehub
- python313Packages.kernels
- python313Packages.kokoro
- python313Packages.kserve-storage
- python313Packages.lacuscore
- python313Packages.langchain-chroma
- python313Packages.langchain-fireworks
- python313Packages.langchain-huggingface
- python313Packages.langchain-mistralai
- python313Packages.lerobot
- python313Packages.libretranslate
- python313Packages.lida
- python313Packages.litellm
- python313Packages.llama-cloud
- python313Packages.llama-cpp-python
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
- python313Packages.llguidance
- python313Packages.llm-command-r
- python313Packages.llm-gguf
- python313Packages.llm-sentence-transformers
- python313Packages.llmx
- python313Packages.lm-eval
- python313Packages.manga-ocr
- python313Packages.manifest-ml
- python313Packages.markitdown
- python313Packages.mflux
- python313Packages.minari
- python313Packages.mistral-common
- python313Packages.mlx-lm
- python313Packages.mlx-vlm
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.open-clip-torch
- python313Packages.optimum
- python313Packages.optimum-onnx
- python313Packages.outlines
- python313Packages.outlines-core
- python313Packages.paddleocr
- python313Packages.paddlex
- python313Packages.peacasso
- python313Packages.peft
- python313Packages.pgmpy
- python313Packages.pocket-tts
- python313Packages.pyannote-audio
- python313Packages.pypasser
- python313Packages.pytorch-tokenizers
- python313Packages.sentence-transformers
- python313Packages.skorch
- python313Packages.smolagents
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-transformers
- python313Packages.speechbrain
- python313Packages.speechrecognition
- python313Packages.stanza
- python313Packages.staticvectors
- python313Packages.syne-tune
- python313Packages.tami4edgeapi
- python313Packages.timm
- python313Packages.tokenizers
- python313Packages.torchao
- python313Packages.torchdata
- python313Packages.torchinfo
- python313Packages.transformers
- python313Packages.translatehtml
- python313Packages.trl
- python313Packages.txtai
- python313Packages.unclecode-litellm
- python313Packages.unstructured-inference
- python313Packages.vqgan-jax
- python313Packages.whisperx
- python313Packages.xformers
- python313Packages.xgrammar
- python314Packages.accelerate
- python314Packages.amd-quark
- python314Packages.argilla
- python314Packages.argos-translate-files
- python314Packages.argostranslate
- python314Packages.banks
- python314Packages.chromadb
- python314Packages.cleanvision
- python314Packages.cltk
- python314Packages.cohere
- python314Packages.colbert-ai
- python314Packages.compressed-tensors
- python314Packages.crewai
- python314Packages.ctranslate2
- python314Packages.curated-transformers
- python314Packages.daft
- python314Packages.datasets
- python314Packages.datasets_3
- python314Packages.diffusers
- python314Packages.effdet
- python314Packages.emmiai-noether
- python314Packages.evaluate
- python314Packages.fastembed
- python314Packages.faster-whisper
- python314Packages.fireworks-ai
- python314Packages.flash-linear-attention
- python314Packages.flyingsquid
- python314Packages.gliner
- python314Packages.gradio
- python314Packages.gradio-client
- python314Packages.gradio-pdf
- python314Packages.guidance
- python314Packages.heretic-llm
- python314Packages.hf-gradio
- python314Packages.hf-xet
- python314Packages.huggingface-hub
- python314Packages.huggingface-hub_0
- python314Packages.k-diffusion
- python314Packages.kagglehub
- python314Packages.kernels
- python314Packages.kokoro
- python314Packages.kserve-storage
- python314Packages.lacuscore
- python314Packages.langchain-chroma
- python314Packages.langchain-fireworks
- python314Packages.langchain-huggingface
- python314Packages.langchain-mistralai
- python314Packages.libretranslate
- python314Packages.lida
- python314Packages.litellm
- python314Packages.llama-cpp-python
- python314Packages.llama-index
- python314Packages.llama-index-cli
- python314Packages.llama-index-core
- python314Packages.llama-index-embeddings-google-genai
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llama-index-embeddings-ollama
- python314Packages.llama-index-embeddings-openai
- python314Packages.llama-index-embeddings-openai-like
- python314Packages.llama-index-graph-stores-neo4j
- python314Packages.llama-index-graph-stores-neptune
- python314Packages.llama-index-legacy
- python314Packages.llama-index-llms-ollama
- python314Packages.llama-index-llms-openai
- python314Packages.llama-index-llms-openai-like
- python314Packages.llama-index-readers-database
- python314Packages.llama-index-readers-file
- python314Packages.llama-index-readers-json
- python314Packages.llama-index-readers-s3
- python314Packages.llama-index-readers-twitter
- python314Packages.llama-index-readers-txtai
- python314Packages.llama-index-readers-weather
- python314Packages.llama-index-vector-stores-chroma
- python314Packages.llama-index-vector-stores-faiss
- python314Packages.llama-index-vector-stores-google
- python314Packages.llama-index-vector-stores-milvus
- python314Packages.llama-index-vector-stores-postgres
- python314Packages.llama-index-vector-stores-qdrant
- python314Packages.llguidance
- python314Packages.llm-command-r
- python314Packages.llm-gguf
- python314Packages.llm-sentence-transformers
- python314Packages.llmx
- python314Packages.lm-eval
- python314Packages.manga-ocr
- python314Packages.manifest-ml
- python314Packages.markitdown
- python314Packages.mflux
- python314Packages.mistral-common
- python314Packages.mlx-lm
- python314Packages.mlx-vlm
- python314Packages.open-clip-torch
- python314Packages.optimum
- python314Packages.optimum-onnx
- python314Packages.outlines-core
- python314Packages.paddlex
- python314Packages.peacasso
- python314Packages.peft
- python314Packages.pgmpy
- python314Packages.pocket-tts
- python314Packages.pyannote-audio
- python314Packages.pypasser
- python314Packages.pytorch-tokenizers
- python314Packages.sentence-transformers
- python314Packages.skorch
- python314Packages.smolagents
- python314Packages.spacy-curated-transformers
- python314Packages.spacy-transformers
- python314Packages.speechbrain
- python314Packages.speechrecognition
- python314Packages.stanza
- python314Packages.staticvectors
- python314Packages.tami4edgeapi
- python314Packages.timm
- python314Packages.tinygrad
- python314Packages.tokenizers
- python314Packages.torchdata
- python314Packages.torchinfo
- python314Packages.transformers
- python314Packages.translatehtml
- python314Packages.trl
- python314Packages.txtai
- python314Packages.unclecode-litellm
- python314Packages.unstructured-inference
- python314Packages.whisperx
- python314Packages.xformers
- python314Packages.xgrammar
- ramalama
- rclip
- rembg
- rlama
- shell-gpt
- tandoor-recipes
- tests.home-assistant-components.tami4
- unstructured-api
- whisper-ctranslate2
- whisperx
- wyoming-faster-whisper

---

Error logs: `x86_64-linux`

python313Packages.docling-core
<pre>test/test_latex_serialization.py::test_constructed_rich_table_doc
test/test_latex_serialization.py::test_constructed_rich_table_doc
test/test_latex_serialization.py::test_latex_paper
test/test_latex_serialization.py::test_latex_paper
test/test_latex_serialization.py::test_latex_paper
test/test_latex_serialization.py::test_latex_paper
test/test_latex_serialization.py::test_latex_paper
  /build/source/docling_core/types/doc/document.py:2461: DeprecationWarning: Field `annotations` is deprecated; use `meta` instead.
    return self.annotations

test/test_profiler.py::test_label_specific_counts
test/test_profiler.py::test_label_specific_counts
test/test_profiler.py::test_label_specific_counts
  /build/source/docling_core/types/doc/document.py:3746: DeprecationWarning: ListItem parent must be a list group, creating one on the fly.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_search_meta.py::test_meta - assert False
============ 1 failed, 366 passed, 2 xfailed, 47 warnings in 15.16s ============</pre>

python313Packages.tensorflow-datasets
<pre>Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: tensorflow_datasets
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
The &#x27;tensorflow-datasets&#x27; derivation has version &#x27;4.9.10&#x27; but .dist-info/METADATA specifies version &#x27;4.9.10+nightly&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

python313Packages.tinygrad
<pre>INTERNALERROR&gt;   File &quot;/nix/store/vlhk713waf6cs0br0hdqinmriw5jp2wa-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 139, in _multicall
INTERNALERROR&gt;     teardown.throw(exception)
INTERNALERROR&gt;     ~~~~~~~~~~~~~~^^^^^^^^^^^
INTERNALERROR&gt;   File &quot;/nix/store/6hgkgy9ka3h3zshn28f0qgmbmvc8d5gv-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/terminal.py&quot;, line 708, in pytest_runtestloop
INTERNALERROR&gt;     result = yield
INTERNALERROR&gt;              ^^^^^
INTERNALERROR&gt;   File &quot;/nix/store/vlhk713waf6cs0br0hdqinmriw5jp2wa-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121, in _multicall
INTERNALERROR&gt;     res = hook_impl.function(*args)
INTERNALERROR&gt;   File &quot;/nix/store/dns6kqfz2zpf1j5175rlabv99wss47p0-python3.13-pytest-xdist-3.8.0/lib/python3.13/site-packages/xdist/dsession.py&quot;, line 138, in pytest_runtestloop
INTERNALERROR&gt;     self.loop_once()
INTERNALERROR&gt;     ~~~~~~~~~~~~~~^^
INTERNALERROR&gt;   File &quot;/nix/store/dns6kqfz2zpf1j5175rlabv99wss47p0-python3.13-pytest-xdist-3.8.0/lib/python3.13/site-packages/xdist/dsession.py&quot;, line 163, in loop_once
INTERNALERROR&gt;     call(**kwargs)
INTERNALERROR&gt;     ~~~~^^^^^^^^^^
INTERNALERROR&gt;   File &quot;/nix/store/dns6kqfz2zpf1j5175rlabv99wss47p0-python3.13-pytest-xdist-3.8.0/lib/python3.13/site-packages/xdist/dsession.py&quot;, line 217, in worker_workerfinished
INTERNALERROR&gt;     assert not crashitem, (crashitem, node)
INTERNALERROR&gt; AssertionError: (&#x27;test/backend/test_dtype.py::TestInt32DType::test_upcast_to_ops&#x27;, &lt;WorkerController gw14&gt;)
INTERNALERROR&gt; assert not &#x27;test/backend/test_dtype.py::TestInt32DType::test_upcast_to_ops&#x27;

========= 1572 passed, 392 skipped, 15 xfailed, 63 warnings in 29.21s ==========</pre>

python314Packages.docling-core
<pre>test/test_latex_serialization.py::test_constructed_rich_table_doc
test/test_latex_serialization.py::test_constructed_rich_table_doc
test/test_latex_serialization.py::test_latex_paper
test/test_latex_serialization.py::test_latex_paper
test/test_latex_serialization.py::test_latex_paper
test/test_latex_serialization.py::test_latex_paper
test/test_latex_serialization.py::test_latex_paper
  /build/source/docling_core/types/doc/document.py:2461: DeprecationWarning: Field `annotations` is deprecated; use `meta` instead.
    return self.annotations

test/test_profiler.py::test_label_specific_counts
test/test_profiler.py::test_label_specific_counts
test/test_profiler.py::test_label_specific_counts
  /build/source/docling_core/types/doc/document.py:3746: DeprecationWarning: ListItem parent must be a list group, creating one on the fly.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_search_meta.py::test_meta - assert False
============ 1 failed, 366 passed, 2 xfailed, 47 warnings in 15.64s ============</pre>

python314Packages.mmengine
<pre>tests/test_visualizer/test_visualizer.py::TestVisualizer::test_chain_call
  /build/source/mmengine/visualization/visualizer.py:683: UserWarning: Warning: The circle is out of bounds, the drawn circle may not be in the image
    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_draw_bboxes
  /build/source/mmengine/visualization/visualizer.py:831: UserWarning: Warning: The polygon is out of bounds, the drawn polygon may not be in the image
    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_draw_featmap
  /build/source/mmengine/visualization/visualizer.py:987: UserWarning: Since the spatial dimensions of overlaid_image: (3, 3) and featmap: torch.Size([4, 3]) are not same, the feature map will be interpolated. This may cause mismatch problems !
    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_init
  /build/source/mmengine/utils/manager.py:113: UserWarning: &lt;class &#x27;mmengine.visualization.visualizer.Visualizer&#x27;&gt; instance named of test_save_dir has been created, the method `get_instance` should not accept any other arguments
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_runner/test_runner.py::TestRunner::test_test - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/build/tmp5hp02v3f...
= 1 failed, 767 passed, 121 skipped, 118 deselected, 449 warnings in 219.71s (0:03:39) =</pre>

seagoat
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built seagoat-1.1.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/seagoat-1.1.0...OK
Repacking wheel as ./seagoat-1.1.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for seagoat-1.1.0-py3-none-any.whl
  - chardet&lt;6.0.0,&gt;=5.2.0 not satisfied by version 6.0.0.post1</pre>
