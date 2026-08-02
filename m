From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [release-26.05] python3Packages.gradio-client: 2.5.0 -> 2.6.0
Date: Sun, 02 Aug 2026 23:56:13 +0000
Message-ID: <548574.c5160959391@nixpkgs.nixlore.dev>
In-Reply-To: <548574@nixpkgs.nixlore.dev>
References: <548574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548574#issuecomment-5160959391
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 548574`
Commit: `0599c7605ea9fda1d05cd3328970cdb47ef35ac9`

---
### `x86_64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- openllm
- python313Packages.kserve
- python313Packages.torchrl
- python313Packages.vllm
- vllm

  :x: 13 packages failed to build:

- exo
- python313Packages.executorch
- python313Packages.kagglehub
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.syne-tune
- python313Packages.tinygrad
- python313Packages.torchtune
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.syne-tune
- python314Packages.torchdata
- python314Packages.torchtitan

  :white_check_mark: 254 packages built:

- aider-chat
- aider-chat-full
- aider-chat-with-bedrock
- aider-chat-with-browser
- aider-chat-with-help
- aider-chat-with-playwright
- alpaca
- babeldoc
- convertx
- crewai (python313Packages.crewai)
- datatrove
- gpt-cli
- heretic (python313Packages.heretic-llm)
- hns
- immich-machine-learning
- lacus
- libretranslate (python313Packages.libretranslate)
- litellm
- markitdown-mcp
- minari (python313Packages.minari)
- mokuro
- newelle
- obliteratus
- open-webui
- owocr
- pocket-tts (python313Packages.pocket-tts)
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
- python313Packages.clu
- python313Packages.cohere
- python313Packages.colbert-ai
- python313Packages.compressed-tensors
- python313Packages.ctranslate2
- python313Packages.curated-transformers
- python313Packages.datasets
- python313Packages.datasets_3
- python313Packages.deepsearch-toolkit
- python313Packages.diffusers
- python313Packages.dm-sonnet
- python313Packages.docling-core
- python313Packages.docling-ibm-models
- python313Packages.effdet
- python313Packages.evaluate
- python313Packages.fastembed
- python313Packages.faster-whisper
- python313Packages.flash-linear-attention
- python313Packages.gliner
- python313Packages.gradio
- python313Packages.gradio-client
- python313Packages.gradio-pdf
- python313Packages.guidance
- python313Packages.hf-gradio
- python313Packages.huggingface-hub
- python313Packages.k-diffusion
- python313Packages.kernels
- python313Packages.kokoro
- python313Packages.kserve-storage
- python313Packages.lacuscore
- python313Packages.langchain-chroma
- python313Packages.langchain-huggingface
- python313Packages.langchain-mistralai
- python313Packages.lerobot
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
- python313Packages.mistral-common
- python313Packages.mlx-lm
- python313Packages.mlx-vlm
- python313Packages.open-clip-torch
- python313Packages.optimum
- python313Packages.optimum-onnx
- python313Packages.outlines
- python313Packages.outlines-core
- python313Packages.paddleocr
- python313Packages.paddlex
- python313Packages.peacasso
- python313Packages.peft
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
- python313Packages.tami4edgeapi
- python313Packages.tensorflow-datasets
- python313Packages.timm
- python313Packages.tokenizers
- python313Packages.torchao
- python313Packages.torchdata
- python313Packages.torchinfo
- python313Packages.torchtitan
- python313Packages.transformers
- python313Packages.translatehtml
- python313Packages.trl
- python313Packages.txtai
- python313Packages.unsloth
- python313Packages.unsloth-zoo
- python313Packages.unstructured-inference
- python313Packages.vqgan-jax
- whisperx (python313Packages.whisperx)
- python313Packages.xformers
- python313Packages.xgrammar
- python314Packages.accelerate
- python314Packages.amd-quark
- python314Packages.argilla
- python314Packages.banks
- python314Packages.chromadb
- python314Packages.cleanvision
- python314Packages.cohere
- python314Packages.colbert-ai
- python314Packages.compressed-tensors
- python314Packages.crewai
- python314Packages.ctranslate2
- python314Packages.curated-transformers
- python314Packages.datasets
- python314Packages.datasets_3
- python314Packages.deepsearch-toolkit
- python314Packages.diffusers
- python314Packages.docling-core
- python314Packages.docling-ibm-models
- python314Packages.effdet
- python314Packages.evaluate
- python314Packages.fastembed
- python314Packages.faster-whisper
- python314Packages.flash-linear-attention
- python314Packages.gliner
- python314Packages.gradio
- python314Packages.gradio-client
- python314Packages.gradio-pdf
- python314Packages.guidance
- python314Packages.heretic-llm
- python314Packages.hf-gradio
- python314Packages.huggingface-hub
- python314Packages.k-diffusion
- python314Packages.kagglehub
- python314Packages.kernels
- python314Packages.kserve-storage
- python314Packages.lacuscore
- python314Packages.langchain-chroma
- python314Packages.langchain-huggingface
- python314Packages.langchain-mistralai
- python314Packages.lida
- python314Packages.litellm
- python314Packages.llama-cpp-python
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
- python314Packages.pocket-tts
- python314Packages.pyannote-audio
- python314Packages.pypasser
- python314Packages.pytorch-tokenizers
- python314Packages.sentence-transformers
- python314Packages.skorch
- python314Packages.smolagents
- python314Packages.speechbrain
- python314Packages.speechrecognition
- python314Packages.stanza
- python314Packages.staticvectors
- python314Packages.tami4edgeapi
- python314Packages.timm
- python314Packages.tinygrad
- python314Packages.tokenizers
- python314Packages.torchinfo
- python314Packages.transformers
- python314Packages.trl
- python314Packages.txtai
- python314Packages.unstructured-inference
- python314Packages.whisperx
- python314Packages.xformers
- python314Packages.xgrammar
- ramalama
- rclip
- rembg
- rlama
- seagoat
- shell-gpt
- tandoor-recipes
- tests.home-assistant-components.tami4
- tts
- unstructured-api
- vectorcode
- vimPlugins.vectorcode-nvim
- whisper-ctranslate2
- wyoming-faster-whisper

---

Error logs: `x86_64-linux`

python313Packages.kagglehub
<pre>                        )

&gt;               sys.exit(1)
E               SystemExit: 1

/nix/store/sy8f6r7nwv1hw3iwcrp63pb7s27pr4ic-python3.13-werkzeug-3.1.6/lib/python3.13/site-packages/werkzeug/serving.py:782: SystemExit
---------------------------- Captured stderr setup -----------------------------
Address already in use
Port 7778 is in use by another program. Either identify and stop that program, or start the server with a different port.
=============================== warnings summary ===============================
tests/test_http_competition_download.py::TestHttpCompetitionDownload::test_competition_targz_archive_download
tests/test_http_dataset_download.py::TestHttpDatasetDownload::test_versioned_dataset_targz_archive_download
tests/test_http_model_download.py::TestHttpModelDownload::test_model_archive_targz_download
  /nix/store/7i1vl5dgryr2vzpacw8svv0zrgvl7fdp-python3.13-kagglehub-1.0.1/lib/python3.13/site-packages/kagglehub/http_resolver.py:301: DeprecationWarning: Python 3.14 will, by default, filter extracted tar archives and reject files or modify their metadata. Use the filter argument to control this behavior.
    f.extractall(out_path)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_kaggle_cache_notebook_output_download.py::TestKaggleCacheNotebookOutputDownload::test_kaggle_resolver_skipped - SystemExit: 1
====== 277 passed, 1 deselected, 3 warnings, 1 error in 166.53s (0:02:46) ======</pre>

python313Packages.syne-tune
<pre>../../nix/store/b8brzpjz3kp5ija4m5yc2496apc1vqyn-python3.13-torch-2.11.0/lib/python3.13/site-packages/torch/jit/_script.py:1488
../../nix/store/b8brzpjz3kp5ija4m5yc2496apc1vqyn-python3.13-torch-2.11.0/lib/python3.13/site-packages/torch/jit/_script.py:1488
  /nix/store/b8brzpjz3kp5ija4m5yc2496apc1vqyn-python3.13-torch-2.11.0/lib/python3.13/site-packages/torch/jit/_script.py:1488: DeprecationWarning: `torch.jit.script` is deprecated. Please switch to `torch.compile` or `torch.export`.
    warnings.warn(

tst/blackbox_repository/test_surrogate.py::test_different_surrogates[surrogate0]
  /nix/store/h5anx60a8nhkqj0i4f0z2sz2ss4kjqhg-python3.13-scikit-learn-1.8.0/lib/python3.13/site-packages/sklearn/neural_network/_multilayer_perceptron.py:1775: DataConversionWarning: A column-vector y was passed when a 1d array was expected. Please change the shape of y to (n_samples, ), for example using ravel().
    y = column_or_1d(y, warn=True)

tst/blackbox_repository/test_surrogate.py::test_different_surrogates[surrogate0]
  /nix/store/h5anx60a8nhkqj0i4f0z2sz2ss4kjqhg-python3.13-scikit-learn-1.8.0/lib/python3.13/site-packages/sklearn/neural_network/_multilayer_perceptron.py:785: ConvergenceWarning: Stochastic Optimizer: Maximum iterations (200) reached and the optimization hasn&#x27;t converged yet.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tst/blackbox_repository/test_blackbox.py::test_blackbox_fidelity - Failed: Timeout (&gt;1.0s) from pytest-timeout.
FAILED tst/blackbox_repository/test_simulated_backend.py::test_pause_and_resume - assert np.float64(1.4225330208092266) == np.float64(1.4156325618936134)
FAILED tst/experiments/test_plotting.py::test_filter_final_row_per_trial - Failed: Timeout (&gt;1.0s) from pytest-timeout.
FAILED tst/trial_backend/test_python_backend.py::test_python_backend - Failed: Timeout (&gt;5.0s) from pytest-timeout.
= 4 failed, 140 passed, 33 skipped, 4 deselected, 4 warnings in 70.39s (0:01:10) =</pre>

python313Packages.tinygrad
<pre>
    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

../../nix/store/ifwv39kjk4jhzymgxaai3964ks595xjx-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434
../../nix/store/ifwv39kjk4jhzymgxaai3964ks595xjx-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434
../../nix/store/ifwv39kjk4jhzymgxaai3964ks595xjx-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434
../../nix/store/ifwv39kjk4jhzymgxaai3964ks595xjx-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434
../../nix/store/ifwv39kjk4jhzymgxaai3964ks595xjx-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434
../../nix/store/ifwv39kjk4jhzymgxaai3964ks595xjx-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434
../../nix/store/ifwv39kjk4jhzymgxaai3964ks595xjx-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434
../../nix/store/ifwv39kjk4jhzymgxaai3964ks595xjx-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434
../../nix/store/ifwv39kjk4jhzymgxaai3964ks595xjx-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434
  /nix/store/ifwv39kjk4jhzymgxaai3964ks595xjx-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434: PytestConfigWarning: Unknown config option: timeout_method

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/unit/test_tqdm.py::TestProgressBar::test_tqdm_perf_high_iter - assert 0.004176822490990162 &lt; (5 * 0.00041675101965665817)
= 1 failed, 2495 passed, 544 skipped, 45 xfailed, 27 warnings in 454.94s (0:07:34) =</pre>

python314Packages.syne-tune
<pre>INFO     syne_tune.backend.local_backend:local_backend.py:217 running subprocess with command: /nix/store/kzc8shyf72wyx2f88pchbhmnwal06an9-python3-3.14.6/bin/python3.14 /build/source/syne_tune/backend/python_backend/python_entrypoint.py --x 3 --tune_function_root /build/tmpxim230ov/tune_function --tune_function_hash 38c5e6b53a43011d4b539385a0f06601 --st_checkpoint_dir /build/tmpxim230ov/1/checkpoints
=============================== warnings summary ===============================
../../nix/store/4s9f6ivnym8f6lnx67g6xfd51w6w5ch9-python3.14-torch-2.11.0/lib/python3.14/site-packages/torch/jit/_script.py:1482
../../nix/store/4s9f6ivnym8f6lnx67g6xfd51w6w5ch9-python3.14-torch-2.11.0/lib/python3.14/site-packages/torch/jit/_script.py:1482
  /nix/store/4s9f6ivnym8f6lnx67g6xfd51w6w5ch9-python3.14-torch-2.11.0/lib/python3.14/site-packages/torch/jit/_script.py:1482: DeprecationWarning: `torch.jit.script` is not supported in Python 3.14+ and may break. Please switch to `torch.compile` or `torch.export`.
    warnings.warn(

tst/blackbox_repository/test_surrogate.py::test_different_surrogates[surrogate0]
  /nix/store/s8clv396yajb5l58zx84r7i09jq42bpg-python3.14-scikit-learn-1.8.0/lib/python3.14/site-packages/sklearn/neural_network/_multilayer_perceptron.py:1775: DataConversionWarning: A column-vector y was passed when a 1d array was expected. Please change the shape of y to (n_samples, ), for example using ravel().
    y = column_or_1d(y, warn=True)

tst/blackbox_repository/test_surrogate.py::test_different_surrogates[surrogate0]
  /nix/store/s8clv396yajb5l58zx84r7i09jq42bpg-python3.14-scikit-learn-1.8.0/lib/python3.14/site-packages/sklearn/neural_network/_multilayer_perceptron.py:785: ConvergenceWarning: Stochastic Optimizer: Maximum iterations (200) reached and the optimization hasn&#x27;t converged yet.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tst/experiments/test_plotting.py::test_filter_final_row_per_trial - Failed: Timeout (&gt;1.0s) from pytest-timeout.
FAILED tst/trial_backend/test_python_backend.py::test_python_backend - Failed: Timeout (&gt;5.0s) from pytest-timeout.
= 2 failed, 142 passed, 33 skipped, 4 deselected, 4 warnings in 72.67s (0:01:12) =</pre>

python314Packages.torchdata
<pre>test/stateful_dataloader/test_dataloader.py::TestDataLoaderDeviceTypeCPU::test_nested_tensor_multiprocessing_context_fork_cpu
test/stateful_dataloader/test_dataloader.py::TestDataLoaderDeviceTypeCPU::test_nested_tensor_multiprocessing_context_fork_cpu
test/stateful_dataloader/test_dataloader.py::TestDataLoaderDeviceTypeCPU::test_nested_tensor_multiprocessing_context_fork_cpu
test/stateful_dataloader/test_dataloader.py::TestDataLoaderDeviceTypeCPU::test_nested_tensor_multiprocessing_context_fork_cpu
test/stateful_dataloader/test_dataloader.py::TestDataLoaderDeviceTypeCPU::test_nested_tensor_multiprocessing_context_fork_cpu
test/stateful_dataloader/test_dataloader.py::TestDataLoaderDeviceTypeCPU::test_nested_tensor_multiprocessing_context_fork_cpu
test/stateful_dataloader/test_dataloader.py::TestDataLoaderDeviceTypeCPU::test_nested_tensor_multiprocessing_context_fork_cpu
test/stateful_dataloader/test_dataloader.py::TestDataLoaderDeviceTypeCPU::test_nested_tensor_multiprocessing_context_fork_cpu
  /nix/store/kzc8shyf72wyx2f88pchbhmnwal06an9-python3-3.14.6/lib/python3.14/multiprocessing/popen_fork.py:76: DeprecationWarning: This process (pid=276) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/stateful_dataloader/test_dataloader.py::TestDataLoader::test_large_sampler_indices - AssertionError: True is not false

To execute this test, run the following from the base repo dir:
    python test/stateful_dataloader/test_dataloader.py TestDataLoader.test_large_sampler_indices

This message can be suppressed by setting PYTORCH_PRINT_REPRO_ON_FAILURE=0
===== 1 failed, 453 passed, 26 skipped, 134 warnings in 2922.59s (0:48:42) =====</pre>
