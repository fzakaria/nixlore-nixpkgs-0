From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.tensorflow: 2.19.0 -> 2.20.0
Date: Mon, 08 Sep 2025 13:34:18 +0000
Message-ID: <436579.c3266354001@nixpkgs.nixlore.dev>
In-Reply-To: <436579@nixpkgs.nixlore.dev>
References: <436579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436579#issuecomment-3266354001
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 436579`
Commit: `833a6a80d7346557590dcdb76da13867fb122a7e`

---
### `x86_64-linux`

  :x: 23 packages failed to build:

- deface
- deface.dist
- docling-serve (python313Packages.docling-serve)
- docling-serve.dist (python313Packages.docling-serve.dist)
- exo
- exo.dist
- immich-machine-learning
- immich-machine-learning.dist
- local-ai
- python312Packages.docling-serve
- python312Packages.docling-serve.dist
- python312Packages.insightface
- python312Packages.insightface.dist
- python312Packages.tinygrad
- python312Packages.tinygrad.dist
- python312Packages.ultralytics
- python312Packages.ultralytics.dist
- python313Packages.insightface
- python313Packages.insightface.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.ultralytics
- python313Packages.ultralytics.dist

  :white_check_mark: 249 packages built:

- adoptopenjdk-icedtea-web
- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- aitrack
- alpaca
- calibre
- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- docling (python313Packages.docling)
- docling.dist (python313Packages.docling.dist)
- envision
- firefox-beta-unwrapped
- firefox-beta-unwrapped.debug
- firefox-beta-unwrapped.symbols
- firefox-devedition-unwrapped
- firefox-devedition-unwrapped.debug
- firefox-devedition-unwrapped.symbols
- firefox-unwrapped
- firefox-unwrapped.debug
- firefox-unwrapped.symbols
- firefoxpwa
- frigate
- gpt2tc
- home-assistant-component-tests.tami4
- ieda
- lacus
- lacus.dist
- librewolf-unwrapped
- librewolf-unwrapped.debug
- livecaptions
- maa-assistant-arknights
- maa-cli
- magika (python313Packages.magika)
- magika.dist (python313Packages.magika.dist)
- monado
- newelle
- obs-studio-plugins.obs-backgroundremoval
- onnxruntime
- onnxruntime.dev
- onnxruntime.dist
- open-webui
- open-webui.dist
- openseeface
- opentrack
- owocr
- owocr.dist
- piper-phonemize
- piper-tts
- python312Packages.baselines
- python312Packages.baselines.dist
- python312Packages.chromadb
- python312Packages.chromadb.dist
- python312Packages.crewai
- python312Packages.crewai.dist
- python312Packages.docling
- python312Packages.docling-jobkit
- python312Packages.docling-jobkit.dist
- python312Packages.docling.dist
- python312Packages.energyflow
- python312Packages.energyflow.dist
- python312Packages.fastembed
- python312Packages.fastembed.dist
- python312Packages.faster-whisper
- python312Packages.faster-whisper.dist
- python312Packages.gliner
- python312Packages.gliner.dist
- python312Packages.gpt-2-simple
- python312Packages.gpt-2-simple.dist
- python312Packages.imgcat
- python312Packages.imgcat.dist
- python312Packages.kserve
- python312Packages.kserve.dist
- python312Packages.lacuscore
- python312Packages.lacuscore.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.langchain-huggingface
- python312Packages.langchain-huggingface.dist
- python312Packages.llama-index
- python312Packages.llama-index-cli
- python312Packages.llama-index-cli.dist
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-huggingface.dist
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-chroma.dist
- python312Packages.llama-index.dist
- python312Packages.llm-sentence-transformers
- python312Packages.llm-sentence-transformers.dist
- python312Packages.magika
- python312Packages.magika.dist
- python312Packages.manifest-ml
- python312Packages.manifest-ml.dist
- python312Packages.markitdown
- python312Packages.markitdown.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.onnxruntime
- python312Packages.onnxruntime.dist
- python312Packages.outlines
- python312Packages.outlines.dist
- python312Packages.piper-phonemize
- python312Packages.piper-phonemize.dist
- python312Packages.pymanopt
- python312Packages.pymanopt.dist
- python312Packages.pypasser
- python312Packages.pypasser.dist
- python312Packages.pysilero-vad
- python312Packages.pysilero-vad.dist
- python312Packages.rapidocr
- python312Packages.rapidocr-onnxruntime
- python312Packages.rapidocr-onnxruntime.dist
- python312Packages.rapidocr.dist
- python312Packages.rembg
- python312Packages.rembg.dist
- python312Packages.sentence-transformers
- python312Packages.sentence-transformers.dist
- python312Packages.speechrecognition
- python312Packages.speechrecognition.dist
- python312Packages.tami4edgeapi
- python312Packages.tami4edgeapi.dist
- python312Packages.tensorflow (python312Packages.tensorflow-bin, python312Packages.tensorflowWithoutCuda)
- python312Packages.tensorflow.dist (python312Packages.tensorflow-bin.dist, python312Packages.tensorflowWithoutCuda.dist)
- python312Packages.tensorflow-datasets
- python312Packages.tensorflow-datasets.dist
- python312Packages.tensorflowWithCuda
- python312Packages.tensorflowWithCuda.dist
- python312Packages.tf-keras
- python312Packages.tf-keras.dist
- python312Packages.tf2onnx
- python312Packages.tf2onnx.dist
- python312Packages.tflearn
- python312Packages.tflearn.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- vllm (python312Packages.vllm)
- vllm.dist (python312Packages.vllm.dist)
- python312Packages.whisperx
- python312Packages.whisperx.dist
- python313Packages.baselines
- python313Packages.baselines.dist
- python313Packages.chromadb
- python313Packages.chromadb.dist
- python313Packages.docling-jobkit
- python313Packages.docling-jobkit.dist
- python313Packages.energyflow
- python313Packages.energyflow.dist
- python313Packages.fastembed
- python313Packages.fastembed.dist
- python313Packages.faster-whisper
- python313Packages.faster-whisper.dist
- python313Packages.gliner
- python313Packages.gliner.dist
- python313Packages.gpt-2-simple
- python313Packages.gpt-2-simple.dist
- python313Packages.imgcat
- python313Packages.imgcat.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-cli.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma.dist
- python313Packages.llama-index.dist
- python313Packages.llm-sentence-transformers
- python313Packages.llm-sentence-transformers.dist
- python313Packages.manifest-ml
- python313Packages.manifest-ml.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.onnxruntime
- python313Packages.onnxruntime.dist
- python313Packages.outlines
- python313Packages.outlines.dist
- python313Packages.piper-phonemize
- python313Packages.piper-phonemize.dist
- python313Packages.pymanopt
- python313Packages.pymanopt.dist
- python313Packages.pypasser
- python313Packages.pypasser.dist
- python313Packages.pysilero-vad
- python313Packages.pysilero-vad.dist
- python313Packages.rapidocr
- python313Packages.rapidocr-onnxruntime
- python313Packages.rapidocr-onnxruntime.dist
- python313Packages.rapidocr.dist
- python313Packages.rembg
- python313Packages.rembg.dist
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- python313Packages.speechrecognition
- python313Packages.speechrecognition.dist
- python313Packages.tami4edgeapi
- python313Packages.tami4edgeapi.dist
- python313Packages.tensorflow (python313Packages.tensorflow-bin, python313Packages.tensorflowWithoutCuda)
- python313Packages.tensorflow.dist (python313Packages.tensorflow-bin.dist, python313Packages.tensorflowWithoutCuda.dist)
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist
- python313Packages.tensorflowWithCuda
- python313Packages.tensorflowWithCuda.dist
- python313Packages.tf-keras
- python313Packages.tf-keras.dist
- python313Packages.tf2onnx
- python313Packages.tf2onnx.dist
- python313Packages.tflearn
- python313Packages.tflearn.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- rapidraw
- rembg
- rembg.dist
- seagoat
- seagoat.dist
- sitespeed-io
- thunderbird-unwrapped (thunderbird-latest-unwrapped, thunderbirdPackages.thunderbird, thunderbirdPackages.thunderbird-latest)
- thunderbird-unwrapped.debug (thunderbird-latest-unwrapped.debug, thunderbirdPackages.thunderbird-latest.debug, thunderbirdPackages.thunderbird.debug)
- thunderbird-unwrapped.symbols (thunderbird-latest-unwrapped.symbols, thunderbirdPackages.thunderbird-latest.symbols, thunderbirdPackages.thunderbird.symbols)
- tts
- tts.dist
- unbook
- unstructured-api
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim
- whisper-ctranslate2
- whisper-ctranslate2.dist
- witnessme
- witnessme.dist
- wivrn
- wyoming-faster-whisper
- wyoming-faster-whisper.dist
- wyoming-openwakeword
- wyoming-openwakeword.dist

---

Error logs: `x86_64-linux`

deface
<pre>    @     0x7ffff7b778af  object_vacall
    @     0x7ffff7b77b1b  PyObject_CallMethodObjArgs
    @     0x7ffff7c831aa  PyImport_ImportModuleLevelObject
    @     0x7ffff7cfb434  _PyEval_EvalFrameDefault
    @     0x7ffff7d01567  PyEval_EvalCode
    @     0x7ffff7d16c6f  builtin_exec
    @     0x7ffff7aa7ba0  cfunction_vectorcall_FASTCALL_KEYWORDS
    @     0x7ffff7cef299  _PyEval_EvalFrameDefault
    @     0x7ffff7b7ac0d  map_next
    @     0x7ffff7b84049  _list_extend
    @     0x7ffff7b8466b  list_vectorcall
    @     0x7ffff7cef9ab  _PyEval_EvalFrameDefault
    @     0x7ffff7d01567  PyEval_EvalCode
    @     0x7ffff7d086ea  run_eval_code_obj
    @     0x7ffff7d08927  run_mod
    @     0x7ffff7d0c3f0  Py_RunMain
    @     0x7ffff76324d8  __libc_start_call_main
    @     0x7ffff763259b  __libc_start_main@GLIBC_2.2.5
    @           0x401075  _start
/nix/store/0bas9i0617zw29vkps6b0h87161h3fhd-python-imports-check-hook.sh/nix-support/setup-hook: line 6:   232 Aborted                    (core dumped) ( cd "$pythonImportsCheckOutput" && /nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/bin/python3.13 -c 'import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))' ${pythonImportsCheck[*]} )</pre>

docling-serve
<pre>adding 'docling_serve/datamodel/requests.py'
adding 'docling_serve/datamodel/responses.py'
adding 'docling_serve-1.1.0.dist-info/licenses/LICENSE'
adding 'docling_serve-1.1.0.dist-info/METADATA'
adding 'docling_serve-1.1.0.dist-info/WHEEL'
adding 'docling_serve-1.1.0.dist-info/entry_points.txt'
adding 'docling_serve-1.1.0.dist-info/top_level.txt'
adding 'docling_serve-1.1.0.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built docling_serve-1.1.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/docling_serve-1.1.0...OK
Repacking wheel as ./docling_serve-1.1.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for docling_serve-1.1.0-py3-none-any.whl
  - docling-mcp not installed</pre>

python312Packages.insightface
<pre>    @     0x7ffff79f658a  PyImport_ImportModuleLevelObject
    @     0x7ffff7c72a94  _PyEval_EvalFrameDefault
    @     0x7ffff7c77d37  PyEval_EvalCode
    @     0x7ffff7c81ec5  builtin_exec
    @     0x7ffff7aa76a0  cfunction_vectorcall_FASTCALL_KEYWORDS
    @     0x7ffff7c6763c  _PyEval_EvalFrameDefault
    @     0x7ffff7aef97f  object_vacall
    @     0x7ffff7b4ef4b  PyObject_CallMethodObjArgs
    @     0x7ffff79f658a  PyImport_ImportModuleLevelObject
    @     0x7ffff7aa76a0  cfunction_vectorcall_FASTCALL_KEYWORDS
    @     0x7ffff7c6763c  _PyEval_EvalFrameDefault
    @     0x7ffff7aef97f  object_vacall
    @     0x7ffff7b4ef4b  PyObject_CallMethodObjArgs
    @     0x7ffff79f5afc  PyImport_ImportModuleLevelObject
    @     0x7ffff7c72a94  _PyEval_EvalFrameDefault
    @     0x7ffff7c77d37  PyEval_EvalCode
    @     0x7ffff7c81ec5  builtin_exec
    @     0x7ffff7aa76a0  cfunction_vectorcall_FASTCALL_KEYWORDS
    @     0x7ffff7c6763c  _PyEval_EvalFrameDefault
/nix/store/8yiywxnv09bihzrg8mjaahj20nh7h6ir-python-imports-check-hook.sh/nix-support/setup-hook: line 6:   421 Aborted                    (core dumped) ( cd "$pythonImportsCheckOutput" && /nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/bin/python3.12 -c 'import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))' ${pythonImportsCheck[*]} )</pre>

python312Packages.tinygrad
<pre>  File "/nix/store/gdqpb3mlak18y5xbs6h06scq1n53sq4g-python3.12-pytest-xdist-3.8.0/lib/python3.12/site-packages/xdist/remote.py", line 427 in <module>
  File "/nix/store/453h2lzg9ca2k10553s1pfq1wnfpxs9k-python3.12-execnet-2.1.1/lib/python3.12/site-packages/execnet/gateway_base.py", line 1291 in executetask
  File "/nix/store/453h2lzg9ca2k10553s1pfq1wnfpxs9k-python3.12-execnet-2.1.1/lib/python3.12/site-packages/execnet/gateway_base.py", line 341 in run
  File "/nix/store/453h2lzg9ca2k10553s1pfq1wnfpxs9k-python3.12-execnet-2.1.1/lib/python3.12/site-packages/execnet/gateway_base.py", line 411 in _perform_spawn
  File "/nix/store/453h2lzg9ca2k10553s1pfq1wnfpxs9k-python3.12-execnet-2.1.1/lib/python3.12/site-packages/execnet/gateway_base.py", line 389 in integrate_as_primary_thread
  File "/nix/store/453h2lzg9ca2k10553s1pfq1wnfpxs9k-python3.12-execnet-2.1.1/lib/python3.12/site-packages/execnet/gateway_base.py", line 1273 in serve
  File "/nix/store/453h2lzg9ca2k10553s1pfq1wnfpxs9k-python3.12-execnet-2.1.1/lib/python3.12/site-packages/execnet/gateway_base.py", line 1806 in serve
  File "<string>", line 8 in <module>
  File "<string>", line 1 in <module>

Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg, PIL._imaging, torch._C, torch._C._dynamo.autograd_compiler, torch._C._dynamo.eval_frame, torch._C._dynamo.guards, torch._C._dynamo.utils, torch._C._fft, torch._C._linalg, torch._C._nested, torch._C._nn, torch._C._sparse, torch._C._special, PIL._imagingmath, google._upb._message (total: 16)
[gw58] node down: Not properly terminated

maximum crashed workers reached: 48
[gw59] node down: Not properly terminated

maximum crashed workers reached: 48

================== xdist: maximum crashed workers reached: 48 ==================
============================ no tests ran in 24.51s ============================</pre>

python312Packages.ultralytics
<pre>  File "/nix/store/93fbi42cynnbx2nd0rckiqkhj23bhks8-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/93fbi42cynnbx2nd0rckiqkhj23bhks8-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/ggk45c8i53zyrs8w9vy7l4bqmmsjjjlc-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/main.py", line 367 in pytest_runtestloop
  File "/nix/store/93fbi42cynnbx2nd0rckiqkhj23bhks8-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_callers.py", line 121 in _multicall
  File "/nix/store/93fbi42cynnbx2nd0rckiqkhj23bhks8-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/93fbi42cynnbx2nd0rckiqkhj23bhks8-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/ggk45c8i53zyrs8w9vy7l4bqmmsjjjlc-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/main.py", line 343 in _main
  File "/nix/store/ggk45c8i53zyrs8w9vy7l4bqmmsjjjlc-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/main.py", line 289 in wrap_session
  File "/nix/store/ggk45c8i53zyrs8w9vy7l4bqmmsjjjlc-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/main.py", line 336 in pytest_cmdline_main
  File "/nix/store/93fbi42cynnbx2nd0rckiqkhj23bhks8-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_callers.py", line 121 in _multicall
  File "/nix/store/93fbi42cynnbx2nd0rckiqkhj23bhks8-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/93fbi42cynnbx2nd0rckiqkhj23bhks8-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/ggk45c8i53zyrs8w9vy7l4bqmmsjjjlc-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/config/__init__.py", line 175 in main
  File "/nix/store/ggk45c8i53zyrs8w9vy7l4bqmmsjjjlc-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/config/__init__.py", line 201 in console_main
  File "/nix/store/ggk45c8i53zyrs8w9vy7l4bqmmsjjjlc-python3.12-pytest-8.4.1/lib/python3.12/site-packages/pytest/__main__.py", line 9 in <module>
  File "<frozen runpy>", line 88 in _run_code
  File "<frozen runpy>", line 198 in _run_module_as_main

Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg, torch._C, torch._C._dynamo.autograd_compiler, torch._C._dynamo.eval_frame, torch._C._dynamo.guards, torch._C._dynamo.utils, torch._C._fft, torch._C._linalg, torch._C._nested, torch._C._nn, torch._C._sparse, torch._C._special, PIL._imaging, yaml._yaml, PIL._imagingft, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._pcg64, numpy.random._mt19937, numpy.random._generator, numpy.random._philox, numpy.random._sfc64, numpy.random.mtrand, charset_normalizer.md, requests.packages.charset_normalizer.md, requests.packages.chardet.md, google._upb._message (total: 29)
/nix/store/laspr3dnbk0gwvbriwj2by157f2dw8m9-pytest-check-hook/nix-support/setup-hook: line 23:   916 Aborted                    (core dumped) /nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/bin/python3.12 "${flagsArray[@]}"</pre>

python313Packages.insightface
<pre>    @     0x7ffff7cfb434  _PyEval_EvalFrameDefault
    @     0x7ffff7d01567  PyEval_EvalCode
    @     0x7ffff7d16c6f  builtin_exec
    @     0x7ffff7aa7ba0  cfunction_vectorcall_FASTCALL_KEYWORDS
    @     0x7ffff7cef299  _PyEval_EvalFrameDefault
    @     0x7ffff7b778af  object_vacall
    @     0x7ffff7b77b1b  PyObject_CallMethodObjArgs
    @     0x7ffff7c831aa  PyImport_ImportModuleLevelObject
    @     0x7ffff7aa7ba0  cfunction_vectorcall_FASTCALL_KEYWORDS
    @     0x7ffff7cef299  _PyEval_EvalFrameDefault
    @     0x7ffff7b778af  object_vacall
    @     0x7ffff7b77b1b  PyObject_CallMethodObjArgs
    @     0x7ffff7c8286d  PyImport_ImportModuleLevelObject
    @     0x7ffff7cfb434  _PyEval_EvalFrameDefault
    @     0x7ffff7d01567  PyEval_EvalCode
    @     0x7ffff7d16c6f  builtin_exec
    @     0x7ffff7aa7ba0  cfunction_vectorcall_FASTCALL_KEYWORDS
    @     0x7ffff7cef299  _PyEval_EvalFrameDefault
    @     0x7ffff7b7ac0d  map_next
/nix/store/0bas9i0617zw29vkps6b0h87161h3fhd-python-imports-check-hook.sh/nix-support/setup-hook: line 6:   421 Aborted                    (core dumped) ( cd "$pythonImportsCheckOutput" && /nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/bin/python3.13 -c 'import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))' ${pythonImportsCheck[*]} )</pre>

python313Packages.tinygrad
<pre>  File "/nix/store/r3wzjxnpq41l7s3qbc239s63jakdv7q6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 121 in _multicall
  File "/nix/store/r3wzjxnpq41l7s3qbc239s63jakdv7q6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/r3wzjxnpq41l7s3qbc239s63jakdv7q6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/j4414inys2vfh8g0hi5ij3mylc4w372n-python3.13-pytest-xdist-3.8.0/lib/python3.13/site-packages/xdist/remote.py", line 427 in <module>
  File "/nix/store/afxw0w20lcixz004vynhjrqg0qgpjsbq-python3.13-execnet-2.1.1/lib/python3.13/site-packages/execnet/gateway_base.py", line 1291 in executetask
  File "/nix/store/afxw0w20lcixz004vynhjrqg0qgpjsbq-python3.13-execnet-2.1.1/lib/python3.13/site-packages/execnet/gateway_base.py", line 341 in run
  File "/nix/store/afxw0w20lcixz004vynhjrqg0qgpjsbq-python3.13-execnet-2.1.1/lib/python3.13/site-packages/execnet/gateway_base.py", line 411 in _perform_spawn
  File "/nix/store/afxw0w20lcixz004vynhjrqg0qgpjsbq-python3.13-execnet-2.1.1/lib/python3.13/site-packages/execnet/gateway_base.py", line 389 in integrate_as_primary_thread
  File "/nix/store/afxw0w20lcixz004vynhjrqg0qgpjsbq-python3.13-execnet-2.1.1/lib/python3.13/site-packages/execnet/gateway_base.py", line 1273 in serve
  File "/nix/store/afxw0w20lcixz004vynhjrqg0qgpjsbq-python3.13-execnet-2.1.1/lib/python3.13/site-packages/execnet/gateway_base.py", line 1806 in serve
  File "<string>", line 8 in <module>
  File "<string>", line 1 in <module>

Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg, PIL._imaging, torch._C, torch._C._dynamo.autograd_compiler, torch._C._dynamo.eval_frame, torch._C._dynamo.guards, torch._C._dynamo.utils, torch._C._fft, torch._C._linalg, torch._C._nested, torch._C._nn, torch._C._sparse, torch._C._special, PIL._imagingmath, google._upb._message (total: 16)
[gw49] node down: Not properly terminated

maximum crashed workers reached: 40

================== xdist: maximum crashed workers reached: 40 ==================
============================ no tests ran in 24.44s ============================</pre>

python313Packages.ultralytics
<pre>  File "/nix/store/r3wzjxnpq41l7s3qbc239s63jakdv7q6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/r3wzjxnpq41l7s3qbc239s63jakdv7q6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/l9wxarvas1jpan9s1l0k1a5mx05g3qj6-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py", line 367 in pytest_runtestloop
  File "/nix/store/r3wzjxnpq41l7s3qbc239s63jakdv7q6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 121 in _multicall
  File "/nix/store/r3wzjxnpq41l7s3qbc239s63jakdv7q6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/r3wzjxnpq41l7s3qbc239s63jakdv7q6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/l9wxarvas1jpan9s1l0k1a5mx05g3qj6-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py", line 343 in _main
  File "/nix/store/l9wxarvas1jpan9s1l0k1a5mx05g3qj6-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py", line 289 in wrap_session
  File "/nix/store/l9wxarvas1jpan9s1l0k1a5mx05g3qj6-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py", line 336 in pytest_cmdline_main
  File "/nix/store/r3wzjxnpq41l7s3qbc239s63jakdv7q6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 121 in _multicall
  File "/nix/store/r3wzjxnpq41l7s3qbc239s63jakdv7q6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/r3wzjxnpq41l7s3qbc239s63jakdv7q6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/l9wxarvas1jpan9s1l0k1a5mx05g3qj6-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/config/__init__.py", line 175 in main
  File "/nix/store/l9wxarvas1jpan9s1l0k1a5mx05g3qj6-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/config/__init__.py", line 201 in console_main
  File "/nix/store/l9wxarvas1jpan9s1l0k1a5mx05g3qj6-python3.13-pytest-8.4.1/lib/python3.13/site-packages/pytest/__main__.py", line 9 in <module>
  File "<frozen runpy>", line 88 in _run_code
  File "<frozen runpy>", line 198 in _run_module_as_main

Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg, torch._C, torch._C._dynamo.autograd_compiler, torch._C._dynamo.eval_frame, torch._C._dynamo.guards, torch._C._dynamo.utils, torch._C._fft, torch._C._linalg, torch._C._nested, torch._C._nn, torch._C._sparse, torch._C._special, PIL._imaging, yaml._yaml, PIL._imagingft, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._pcg64, numpy.random._mt19937, numpy.random._generator, numpy.random._philox, numpy.random._sfc64, numpy.random.mtrand, charset_normalizer.md, requests.packages.charset_normalizer.md, requests.packages.chardet.md, google._upb._message (total: 29)
/nix/store/7fz417yp00l583hym4d3ljxml1y9yxdq-pytest-check-hook/nix-support/setup-hook: line 23:   917 Aborted                    (core dumped) /nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/bin/python3.13 "${flagsArray[@]}"</pre>
