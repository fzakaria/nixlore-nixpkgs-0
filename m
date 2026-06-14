From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.safetensors: 0.7.0 -> 0.8.0
Date: Sun, 14 Jun 2026 19:39:50 +0000
Message-ID: <529838.c4702837881@nixpkgs.nixlore.dev>
In-Reply-To: <529838@nixpkgs.nixlore.dev>
References: <529838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529838#issuecomment-4702837881
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 529838`
Commit: `d07b71c09d339c42778db9fbea5a9959625455e1`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- python313Packages.kserve
- python313Packages.torchrl
- python313Packages.vllm
- vllm

  :x: 11 packages failed to build:

- exo
- python313Packages.amd-quark
- python313Packages.onnx-asr
- python313Packages.onnx-ir
- python313Packages.onnxscript
- python313Packages.tinygrad
- python314Packages.amd-quark
- python314Packages.onnx-asr
- python314Packages.onnx-ir
- python314Packages.onnxscript
- python314Packages.tinygrad

  :white_check_mark: 198 packages built:

- adscan
- aider-chat-full
- aider-chat-with-help
- alpaca
- convertx
- frigate
- heretic (python313Packages.heretic-llm)
- hns
- lacus
- libretranslate (python313Packages.libretranslate)
- markitdown-mcp
- minari (python313Packages.minari)
- mokuro
- newelle
- obliteratus
- open-webui
- openllm
- owocr
- pocket-tts (python313Packages.pocket-tts)
- python313Packages.accelerate
- python313Packages.ale-py
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.bambi
- python313Packages.brax
- python313Packages.cleanlab
- python313Packages.cltk
- python313Packages.clu
- python313Packages.colbert-ai
- python313Packages.compressed-tensors
- python313Packages.ctranslate2
- python313Packages.daft
- python313Packages.deepface
- python313Packages.deepsearch-toolkit
- python313Packages.diffusers
- python313Packages.distrax
- python313Packages.dm-sonnet
- python313Packages.docling-core
- python313Packages.docling-ibm-models
- python313Packages.edward
- python313Packages.effdet
- python313Packages.evosax
- python313Packages.executorch
- python313Packages.faster-whisper
- python313Packages.fireworks-ai
- python313Packages.flash-linear-attention
- python313Packages.flax
- python313Packages.flowjax
- python313Packages.gliner
- python313Packages.gradio
- python313Packages.guidance
- python313Packages.gymnasium
- python313Packages.k-diffusion
- python313Packages.keras
- python313Packages.kokoro
- python313Packages.lacuscore
- python313Packages.langchain-fireworks
- python313Packages.langchain-huggingface
- python313Packages.lerobot
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-node-parser-docling
- python313Packages.llguidance
- python313Packages.llm-sentence-transformers
- python313Packages.lm-eval
- python313Packages.manga-ocr
- python313Packages.manifest-ml
- python313Packages.markitdown
- python313Packages.mflux
- python313Packages.mistral-common
- python313Packages.mlx-lm
- python313Packages.mlx-vlm
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.mtcnn
- python313Packages.numpyro
- python313Packages.nutpie
- python313Packages.open-clip-torch
- python313Packages.optimum
- python313Packages.optimum-onnx
- python313Packages.orbax-checkpoint
- python313Packages.orbax-export
- python313Packages.outlines
- python313Packages.outlines-core
- python313Packages.paddleocr
- python313Packages.paddlepaddle
- python313Packages.peacasso
- python313Packages.peft
- python313Packages.pettingzoo
- python313Packages.pyannote-audio
- python313Packages.pymc
- python313Packages.pypasser
- python313Packages.pytensor
- python313Packages.pytorch-tokenizers
- python313Packages.retinaface
- python313Packages.rlax
- python313Packages.safetensors
- python313Packages.sentence-transformers
- python313Packages.shimmy
- python313Packages.skorch
- python313Packages.skrl
- python313Packages.smolagents
- python313Packages.spacy-transformers
- python313Packages.speechrecognition
- python313Packages.stable-baselines3
- python313Packages.stanza
- python313Packages.staticvectors
- python313Packages.tami4edgeapi
- python313Packages.tensorflow-probability
- python313Packages.tianshou
- python313Packages.timm
- python313Packages.torchao
- python313Packages.torchinfo
- python313Packages.torchtitan
- python313Packages.torchtune
- python313Packages.transformers
- python313Packages.translatehtml
- python313Packages.trl
- python313Packages.txtai
- python313Packages.unsloth
- python313Packages.unsloth-zoo
- python313Packages.unstructured-inference
- python313Packages.vmas
- python313Packages.vqgan-jax
- python313Packages.waymax
- whisperx (python313Packages.whisperx)
- python313Packages.xformers
- python313Packages.xgrammar
- python314Packages.accelerate
- python314Packages.colbert-ai
- python314Packages.compressed-tensors
- python314Packages.ctranslate2
- python314Packages.deepsearch-toolkit
- python314Packages.diffusers
- python314Packages.docling-core
- python314Packages.docling-ibm-models
- python314Packages.effdet
- python314Packages.faster-whisper
- python314Packages.fireworks-ai
- python314Packages.flash-linear-attention
- python314Packages.gliner
- python314Packages.gradio
- python314Packages.guidance
- python314Packages.heretic-llm
- python314Packages.k-diffusion
- python314Packages.lacuscore
- python314Packages.langchain-fireworks
- python314Packages.langchain-huggingface
- python314Packages.llguidance
- python314Packages.llm-sentence-transformers
- python314Packages.lm-eval
- python314Packages.manga-ocr
- python314Packages.manifest-ml
- python314Packages.markitdown
- python314Packages.mflux
- python314Packages.mistral-common
- python314Packages.mlx-lm
- python314Packages.mlx-vlm
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.open-clip-torch
- python314Packages.optimum
- python314Packages.optimum-onnx
- python314Packages.orbax-checkpoint
- python314Packages.outlines-core
- python314Packages.peacasso
- python314Packages.peft
- python314Packages.pocket-tts
- python314Packages.pyannote-audio
- python314Packages.pypasser
- python314Packages.pytorch-tokenizers
- python314Packages.safetensors
- python314Packages.sentence-transformers
- python314Packages.skorch
- python314Packages.smolagents
- python314Packages.speechrecognition
- python314Packages.stanza
- python314Packages.staticvectors
- python314Packages.tami4edgeapi
- python314Packages.timm
- python314Packages.torchinfo
- python314Packages.torchtitan
- python314Packages.transformers
- python314Packages.trl
- python314Packages.txtai
- python314Packages.unstructured-inference
- python314Packages.whisperx
- python314Packages.xformers
- python314Packages.xgrammar
- ramalama
- rembg
- rlama
- tests.home-assistant-components.tami4
- tts
- unstructured-api
- vectorcode
- vimPlugins.vectorcode-nvim
- whisper-ctranslate2
- wyoming-faster-whisper

---

Error logs: `x86_64-linux`

python313Packages.onnx-ir
<pre>src/onnx_ir/serde_test.py::TensorProtoTensorTest::test_round_trip_numpy_conversion_from_raw_data_24_INT64
src/onnx_ir/serde_test.py::TensorProtoTensorTest::test_round_trip_numpy_conversion_from_raw_data_40_UINT32
src/onnx_ir/serde_test.py::TensorProtoTensorTest::test_round_trip_numpy_conversion_from_raw_data_44_UINT64
  /build/source/src/onnx_ir/serde_test.py:443: RuntimeWarning: invalid value encountered in cast
    original_array = original_array.astype(onnx_dtype.numpy())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED src/onnx_ir/_safetensors/_safetensors_test.py::SaveSafetensorsTest::test_save_safetensors_callback - TypeError: argument &#x27;tensor_dict&#x27;: &#x27;dict&#x27; object is not an instance of &#x27;TensorSpec&#x27;
FAILED src/onnx_ir/_safetensors/_safetensors_test.py::SaveSafetensorsTest::test_save_safetensors_creates_safetensors_file - TypeError: argument &#x27;tensor_dict&#x27;: &#x27;dict&#x27; object is not an instance of &#x27;TensorSpec&#x27;
FAILED src/onnx_ir/_safetensors/_safetensors_test.py::SaveSafetensorsTest::test_save_safetensors_different_dtypes - TypeError: argument &#x27;tensor_dict&#x27;: &#x27;dict&#x27; object is not an instance of &#x27;TensorSpec&#x27;
FAILED src/onnx_ir/_safetensors/_safetensors_test.py::SaveSafetensorsTest::test_save_safetensors_float8_types - TypeError: argument &#x27;tensor_dict&#x27;: &#x27;dict&#x27; object is not an instance of &#x27;TensorSpec&#x27;
FAILED src/onnx_ir/_safetensors/_safetensors_test.py::SaveSafetensorsTest::test_save_safetensors_loads_correctly - TypeError: argument &#x27;tensor_dict&#x27;: &#x27;dict&#x27; object is not an instance of &#x27;TensorSpec&#x27;
FAILED src/onnx_ir/_safetensors/_safetensors_test.py::SaveSafetensorsTest::test_save_safetensors_no_sharding_when_below_threshold - TypeError: argument &#x27;tensor_dict&#x27;: &#x27;dict&#x27; object is not an instance of &#x27;TensorSpec&#x27;
FAILED src/onnx_ir/_safetensors/_safetensors_test.py::SaveSafetensorsTest::test_save_safetensors_preserves_original_model - TypeError: argument &#x27;tensor_dict&#x27;: &#x27;dict&#x27; object is not an instance of &#x27;TensorSpec&#x27;
FAILED src/onnx_ir/_safetensors/_safetensors_test.py::SaveSafetensorsTest::test_save_safetensors_sharding_preserves_data - TypeError: argument &#x27;tensor_dict&#x27;: &#x27;dict&#x27; object is not an instance of &#x27;TensorSpec&#x27;
FAILED src/onnx_ir/_safetensors/_safetensors_test.py::SaveSafetensorsTest::test_save_safetensors_subbyte_types - TypeError: argument &#x27;tensor_dict&#x27;: &#x27;dict&#x27; object is not an instance of &#x27;TensorSpec&#x27;
FAILED src/onnx_ir/_safetensors/_safetensors_test.py::SaveSafetensorsTest::test_save_safetensors_with_sharding - TypeError: argument &#x27;tensor_dict&#x27;: &#x27;dict&#x27; object is not an instance of &#x27;TensorSpec&#x27;
FAILED src/onnx_ir/_safetensors/_safetensors_test.py::SaveSafetensorsTest::test_save_safetensors_with_subgraphs - TypeError: argument &#x27;tensor_dict&#x27;: &#x27;dict&#x27; object is not an instance of &#x27;TensorSpec&#x27;
========= 11 failed, 1297 passed, 1832 deselected, 8 warnings in 2.66s =========</pre>

python313Packages.tinygrad
<pre>
test/null/test_device.py::TestDevice::test_compiler_autodetect_fallback
test/null/test_device.py::TestDevice::test_env_online
test/null/test_device.py::TestDevice::test_env_overwrite_default_compiler
  /nix/store/w16y0pnha1p2bkbsksilrwrw7l7n3hnx-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/unraisableexception.py:67: PytestUnraisableExceptionWarning: Exception ignored in: &lt;function LLVMCompiler.__del__ at 0x7ffdd2a06d40&gt;

  Traceback (most recent call last):
    File &quot;/build/source/tinygrad/runtime/support/compiler_cpu.py&quot;, line 72, in __del__
      llvm.LLVMDisposePassBuilderOptions(self.pbo)
                                         ^^^^^^^^
  AttributeError: &#x27;CPULLVMCompiler&#x27; object has no attribute &#x27;pbo&#x27;

  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/unit/test_disk_tensor.py::TestSafetensors::test_load_supported_types - json.decoder.JSONDecodeError: Expecting &#x27;,&#x27; delimiter: line 1 column 235 (char 234)
= 1 failed, 4319 passed, 755 skipped, 40 xfailed, 200 warnings in 113.90s (0:01:53) =</pre>

python314Packages.onnx-ir
<pre>src/onnx_ir/serde_test.py::TensorProtoTensorTest::test_round_trip_numpy_conversion_from_raw_data_24_INT64
src/onnx_ir/serde_test.py::TensorProtoTensorTest::test_round_trip_numpy_conversion_from_raw_data_40_UINT32
src/onnx_ir/serde_test.py::TensorProtoTensorTest::test_round_trip_numpy_conversion_from_raw_data_44_UINT64
  /build/source/src/onnx_ir/serde_test.py:443: RuntimeWarning: invalid value encountered in cast
    original_array = original_array.astype(onnx_dtype.numpy())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED src/onnx_ir/_safetensors/_safetensors_test.py::SaveSafetensorsTest::test_save_safetensors_callback - TypeError: argument &#x27;tensor_dict&#x27;: &#x27;dict&#x27; object is not an instance of &#x27;TensorSpec&#x27;
FAILED src/onnx_ir/_safetensors/_safetensors_test.py::SaveSafetensorsTest::test_save_safetensors_creates_safetensors_file - TypeError: argument &#x27;tensor_dict&#x27;: &#x27;dict&#x27; object is not an instance of &#x27;TensorSpec&#x27;
FAILED src/onnx_ir/_safetensors/_safetensors_test.py::SaveSafetensorsTest::test_save_safetensors_different_dtypes - TypeError: argument &#x27;tensor_dict&#x27;: &#x27;dict&#x27; object is not an instance of &#x27;TensorSpec&#x27;
FAILED src/onnx_ir/_safetensors/_safetensors_test.py::SaveSafetensorsTest::test_save_safetensors_float8_types - TypeError: argument &#x27;tensor_dict&#x27;: &#x27;dict&#x27; object is not an instance of &#x27;TensorSpec&#x27;
FAILED src/onnx_ir/_safetensors/_safetensors_test.py::SaveSafetensorsTest::test_save_safetensors_loads_correctly - TypeError: argument &#x27;tensor_dict&#x27;: &#x27;dict&#x27; object is not an instance of &#x27;TensorSpec&#x27;
FAILED src/onnx_ir/_safetensors/_safetensors_test.py::SaveSafetensorsTest::test_save_safetensors_no_sharding_when_below_threshold - TypeError: argument &#x27;tensor_dict&#x27;: &#x27;dict&#x27; object is not an instance of &#x27;TensorSpec&#x27;
FAILED src/onnx_ir/_safetensors/_safetensors_test.py::SaveSafetensorsTest::test_save_safetensors_preserves_original_model - TypeError: argument &#x27;tensor_dict&#x27;: &#x27;dict&#x27; object is not an instance of &#x27;TensorSpec&#x27;
FAILED src/onnx_ir/_safetensors/_safetensors_test.py::SaveSafetensorsTest::test_save_safetensors_sharding_preserves_data - TypeError: argument &#x27;tensor_dict&#x27;: &#x27;dict&#x27; object is not an instance of &#x27;TensorSpec&#x27;
FAILED src/onnx_ir/_safetensors/_safetensors_test.py::SaveSafetensorsTest::test_save_safetensors_subbyte_types - TypeError: argument &#x27;tensor_dict&#x27;: &#x27;dict&#x27; object is not an instance of &#x27;TensorSpec&#x27;
FAILED src/onnx_ir/_safetensors/_safetensors_test.py::SaveSafetensorsTest::test_save_safetensors_with_sharding - TypeError: argument &#x27;tensor_dict&#x27;: &#x27;dict&#x27; object is not an instance of &#x27;TensorSpec&#x27;
FAILED src/onnx_ir/_safetensors/_safetensors_test.py::SaveSafetensorsTest::test_save_safetensors_with_subgraphs - TypeError: argument &#x27;tensor_dict&#x27;: &#x27;dict&#x27; object is not an instance of &#x27;TensorSpec&#x27;
========= 11 failed, 1297 passed, 1832 deselected, 8 warnings in 2.88s =========</pre>

python314Packages.tinygrad
<pre>  /nix/store/cm5a4s84qhm02lg47w2jgbwk3gg75s5s-python3.14-pytest-9.0.3/lib/python3.14/site-packages/_pytest/unraisableexception.py:67: PytestUnraisableExceptionWarning: Exception ignored while calling deallocator &lt;function LLVMCompiler.__del__ at 0x7ffdcde3c7d0&gt;: None

  Traceback (most recent call last):
    File &quot;/build/source/tinygrad/runtime/support/compiler_cpu.py&quot;, line 72, in __del__
      llvm.LLVMDisposePassBuilderOptions(self.pbo)
                                         ^^^^^^^^
  AttributeError: &#x27;CPULLVMCompiler&#x27; object has no attribute &#x27;pbo&#x27;

    warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))

test/backend/test_ops.py::TestOps::test_minimum
test/backend/test_ops.py::TestOps::test_minimum
  /build/source/tinygrad/uop/ops.py:941: DeprecationWarning: Bitwise inversion &#x27;~&#x27; on bool is deprecated and will be removed in Python 3.16. This returns the bitwise inversion of the underlying int object and is usually not what you expect from negating a bool. Use the &#x27;not&#x27; operator for boolean negation or ~int(x) if you really want the bitwise inversion of the underlying int.
    if self.op is Ops.XOR and s1_vmin == s1_vmax == -1 and isinstance(s0_vmin, int) and isinstance(s0_vmax, int): return ~s0_vmax, ~s0_vmin

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/unit/test_disk_tensor.py::TestSafetensors::test_load_supported_types - json.decoder.JSONDecodeError: Expecting &#x27;,&#x27; delimiter: line 1 column 235 (char 234)
= 1 failed, 4319 passed, 755 skipped, 40 xfailed, 200 warnings in 112.27s (0:01:52) =</pre>
