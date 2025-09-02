From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] onnxruntime: 1.22.0 -> 1.22.2
Date: Tue, 02 Sep 2025 07:52:47 +0000
Message-ID: <437307.c3244205093@nixpkgs.nixlore.dev>
In-Reply-To: <437307@nixpkgs.nixlore.dev>
References: <437307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437307#issuecomment-3244205093
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 437307`
Commit: `7a0d3990baafa250881d9d5df1b606af5d8c579f`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- python312Packages.sparsezoo

  :x: 31 packages failed to build:

- docling-serve (python313Packages.docling-serve)
- docling-serve.dist (python313Packages.docling-serve.dist)
- lacus
- lacus.dist
- local-ai
- open-webui
- open-webui.dist
- python312Packages.cleanlab
- python312Packages.cleanlab.dist
- python312Packages.docling-serve
- python312Packages.docling-serve.dist
- python312Packages.lacuscore
- python312Packages.lacuscore.dist
- python312Packages.onnxconverter-common
- python312Packages.onnxconverter-common.dist
- python312Packages.onnxmltools
- python312Packages.onnxmltools.dist
- python312Packages.pytorch-pfn-extras
- python312Packages.pytorch-pfn-extras.dist
- python312Packages.skl2onnx
- python312Packages.skl2onnx.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.onnxconverter-common
- python313Packages.onnxconverter-common.dist
- python313Packages.onnxmltools
- python313Packages.onnxmltools.dist
- python313Packages.pytorch-pfn-extras
- python313Packages.pytorch-pfn-extras.dist
- python313Packages.skl2onnx
- python313Packages.skl2onnx.dist

  :white_check_mark: 259 packages built:

- adoptopenjdk-icedtea-web
- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- aitrack
- alpaca
- calibre
- deface
- deface.dist
- docling (python313Packages.docling)
- docling.dist (python313Packages.docling.dist)
- envision
- exo
- exo.dist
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
- home-assistant-component-tests.tami4
- ieda
- immich-machine-learning
- immich-machine-learning.dist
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
- openseeface
- opentrack
- owocr
- owocr.dist
- piper-phonemize
- piper-tts
- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.brax
- python312Packages.brax.dist
- python312Packages.chromadb
- python312Packages.chromadb.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.deepface
- python312Packages.deepface.dist
- python312Packages.dm-sonnet
- python312Packages.dm-sonnet.dist
- python312Packages.docling
- python312Packages.docling-jobkit
- python312Packages.docling-jobkit.dist
- python312Packages.docling.dist
- python312Packages.edward
- python312Packages.edward.dist
- python312Packages.evosax
- python312Packages.evosax.dist
- python312Packages.fastembed
- python312Packages.fastembed.dist
- python312Packages.faster-whisper
- python312Packages.faster-whisper.dist
- python312Packages.flax
- python312Packages.flax.dist
- python312Packages.gliner
- python312Packages.gliner.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.insightface
- python312Packages.insightface.dist
- python312Packages.keras
- python312Packages.keras.dist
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
- python312Packages.mhcflurry
- python312Packages.mhcflurry.dist
- python312Packages.minari
- python312Packages.minari.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mtcnn
- python312Packages.mtcnn.dist
- python312Packages.onnx
- python312Packages.onnx.dist
- python312Packages.onnxruntime
- python312Packages.onnxruntime-tools
- python312Packages.onnxruntime-tools.dist
- python312Packages.onnxruntime.dist
- python312Packages.onnxslim
- python312Packages.onnxslim.dist
- python312Packages.paddle2onnx
- python312Packages.paddle2onnx.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.piper-phonemize
- python312Packages.piper-phonemize.dist
- python312Packages.pypasser
- python312Packages.pypasser.dist
- python312Packages.pysilero-vad
- python312Packages.pysilero-vad.dist
- python312Packages.rapidocr-onnxruntime
- python312Packages.rapidocr-onnxruntime.dist
- python312Packages.rembg
- python312Packages.rembg.dist
- python312Packages.retinaface
- python312Packages.retinaface.dist
- python312Packages.sentence-transformers
- python312Packages.sentence-transformers.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.speechrecognition
- python312Packages.speechrecognition.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist
- python312Packages.tami4edgeapi
- python312Packages.tami4edgeapi.dist
- python312Packages.tf2onnx
- python312Packages.tf2onnx.dist
- python312Packages.tianshou
- python312Packages.tianshou.dist
- python312Packages.tinygrad
- python312Packages.tinygrad.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python312Packages.tyro
- python312Packages.tyro.dist
- python312Packages.ultralytics
- python312Packages.ultralytics.dist
- python312Packages.unsloth
- python312Packages.unsloth-zoo
- python312Packages.unsloth-zoo.dist
- python312Packages.unsloth.dist
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python312Packages.vqgan-jax
- python312Packages.vqgan-jax.dist
- python312Packages.waymax
- python312Packages.waymax.dist
- python312Packages.whisperx
- python312Packages.whisperx.dist
- python313Packages.chromadb
- python313Packages.chromadb.dist
- python313Packages.docling-jobkit
- python313Packages.docling-jobkit.dist
- python313Packages.fastembed
- python313Packages.fastembed.dist
- python313Packages.faster-whisper
- python313Packages.faster-whisper.dist
- python313Packages.gliner
- python313Packages.gliner.dist
- python313Packages.insightface
- python313Packages.insightface.dist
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
- python313Packages.onnx
- python313Packages.onnx.dist
- python313Packages.onnxruntime
- python313Packages.onnxruntime-tools
- python313Packages.onnxruntime-tools.dist
- python313Packages.onnxruntime.dist
- python313Packages.onnxslim
- python313Packages.onnxslim.dist
- python313Packages.piper-phonemize
- python313Packages.piper-phonemize.dist
- python313Packages.pypasser
- python313Packages.pypasser.dist
- python313Packages.pysilero-vad
- python313Packages.pysilero-vad.dist
- python313Packages.rapidocr-onnxruntime
- python313Packages.rapidocr-onnxruntime.dist
- python313Packages.rembg
- python313Packages.rembg.dist
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- python313Packages.speechrecognition
- python313Packages.speechrecognition.dist
- python313Packages.tami4edgeapi
- python313Packages.tami4edgeapi.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.ultralytics
- python313Packages.ultralytics.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- rapidraw
- rembg
- rembg.dist
- rocmPackages.migraphx (rocmPackages_6.migraphx)
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip, rocmPackages_6.mivisionx, rocmPackages_6.mivisionx-hip)
- rocmPackages.mivisionx-cpu (rocmPackages_6.mivisionx-cpu)
- seagoat
- seagoat.dist
- sitespeed-io
- thunderbird-unwrapped (thunderbird-latest-unwrapped, thunderbirdPackages.thunderbird, thunderbirdPackages.thunderbird-latest)
- thunderbird-unwrapped.debug (thunderbird-latest-unwrapped.debug, thunderbirdPackages.thunderbird-latest.debug, thunderbirdPackages.thunderbird.debug)
- thunderbird-unwrapped.symbols (thunderbird-latest-unwrapped.symbols, thunderbirdPackages.thunderbird-latest.symbols, thunderbirdPackages.thunderbird.symbols)
- unbook
- unstructured-api
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wivrn
- wyoming-faster-whisper
- wyoming-faster-whisper.dist

---

Error logs: `x86_64-linux`

docling-serve
<pre>adding &#x27;docling_serve/datamodel/responses.py&#x27;
adding &#x27;docling_serve-1.1.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;docling_serve-1.1.0.dist-info/METADATA&#x27;
adding &#x27;docling_serve-1.1.0.dist-info/WHEEL&#x27;
adding &#x27;docling_serve-1.1.0.dist-info/entry_points.txt&#x27;
adding &#x27;docling_serve-1.1.0.dist-info/top_level.txt&#x27;
adding &#x27;docling_serve-1.1.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built docling_serve-1.1.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/docling_serve-1.1.0...OK
Repacking wheel as ./docling_serve-1.1.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for docling_serve-1.1.0-py3-none-any.whl
  - docling-mcp not installed</pre>

open-webui
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built open_webui-0.6.25-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/open_webui-0.6.25...OK
Repacking wheel as ./open_webui-0.6.25-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for open_webui-0.6.25-py3-none-any.whl
  - rapidocr-onnxruntime not installed</pre>

python312Packages.cleanlab
<pre>ERROR tests/datalab/test_issue_finder.py::TestIssueFinder::test_underperforming_group_availability_issue_1065[keys=[&#x27;pred_probs&#x27;, &#x27;features&#x27;, &#x27;cluster_ids&#x27;] -&gt; available] - AssertionError
ERROR tests/datalab/test_issue_finder.py::TestIssueFinder::test_underperforming_group_availability_issue_1065[keys=[&#x27;pred_probs&#x27;, &#x27;knn_graph&#x27;, &#x27;cluster_ids&#x27;] -&gt; available] - AssertionError
ERROR tests/datalab/test_issue_finder.py::TestIssueFinder::test_underperforming_group_availability_issue_1065[keys=[&#x27;pred_probs&#x27;, &#x27;features&#x27;, &#x27;knn_graph&#x27;, &#x27;cluster_ids&#x27;] -&gt; available] - AssertionError
ERROR tests/datalab/test_issue_finder.py::TestIssueFinder::test_underperforming_group_availability_issue_1065[keys=[&#x27;pred_probs&#x27;] -&gt; unavailable] - AssertionError
ERROR tests/datalab/test_issue_finder.py::TestIssueFinder::test_get_available_issue_types - AssertionError
ERROR tests/datalab/test_issue_finder.py::TestIssueFinder::test_find_issues - AssertionError
ERROR tests/datalab/test_issue_finder.py::TestIssueFinder::test_validate_issue_types_dict - AssertionError
ERROR tests/datalab/test_issue_finder.py::TestRegressionIssueFinder::test_get_available_issue_types - AssertionError
ERROR tests/datalab/test_report.py::TestReporter::test_init - AssertionError
ERROR tests/datalab/test_report.py::TestReporter::test_report - AssertionError
ERROR tests/datalab/test_report.py::TestReporter::test_get_report[True] - AssertionError
ERROR tests/datalab/test_report.py::TestReporter::test_get_report[False] - AssertionError
ERROR tests/datalab/test_report.py::TestReporter::test_show_all_issues[True-Here is a lab summary\n\nfoo report\n\n\nbar report] - AssertionError
ERROR tests/datalab/test_report.py::TestReporter::test_show_all_issues[False-Here is a lab summary\n\nfoo report] - AssertionError
ERROR tests/datalab/test_report.py::TestReporter::test_summary_with_score - AssertionError
ERROR tests/datalab/test_report.py::TestReporter::test_summary_without_score - AssertionError
ERROR tests/spurious_correlation/test_spurious_correlation.py::TestImagelabReporterAdapter::test_report[dark] - AssertionError
ERROR tests/spurious_correlation/test_spurious_correlation.py::TestImagelabReporterAdapter::test_report[odd_aspect_ratio] - AssertionError
ERROR tests/spurious_correlation/test_spurious_correlation.py::TestImagelabReporterAdapter::test_report[identity] - AssertionError
= 151 failed, 652 passed, 15 deselected, 2 xfailed, 6210 warnings, 233 errors in 340.26s (0:05:40) =</pre>

python312Packages.onnxconverter-common
<pre>Executing pythonImportsCheckPhase
Check whether the following modules can be imported: onnxconverter_common
Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
  File &quot;/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/lib/python3.12/importlib/__init__.py&quot;, line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 999, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/a5qjldm4qlrb99n5iii4yf7la59209dr-python3.12-onnxconverter-common-1.15.0/lib/python3.12/site-packages/onnxconverter_common/__init__.py&quot;, line 20, in &lt;module&gt;
    from .onnx_ops import *  # noqa F403
    ^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/a5qjldm4qlrb99n5iii4yf7la59209dr-python3.12-onnxconverter-common-1.15.0/lib/python3.12/site-packages/onnxconverter_common/onnx_ops.py&quot;, line 12, in &lt;module&gt;
    from onnx.mapping import NP_TYPE_TO_TENSOR_TYPE
ModuleNotFoundError: No module named &#x27;onnx.mapping&#x27;</pre>

python312Packages.pytorch-pfn-extras
<pre>    def state_dict(self) -&gt; Dict[str, Any]:
        self._add_deferred_values()
        state = {}
        try:
            # Save the stats as python scalars in order to avoid
            # different device errors when loading them back
            state = {
&gt;               &quot;_x&quot;: float(self._x),
                      ^^^^^^^^^^^^^^
                &quot;_x2&quot;: float(self._x2),
                &quot;_n&quot;: int(self._n),
            }
E           UserWarning: Converting a tensor with requires_grad=True to a scalar may lead to unexpected behavior.
E           Consider using tensor.detach() first. (Triggered internally at /build/pytorch/torch/csrc/autograd/generated/python_variable_methods.cpp:835.)

pytorch_pfn_extras/reporting.py:360: UserWarning
=========================== short test summary info ============================
FAILED tests/pytorch_pfn_extras_tests/test_reporter.py::test_serialize_tensor_with_grad - UserWarning: Converting a tensor with requires_grad=True to a scalar may lead to unexpected behavior.
Consider using tensor.detach() first. (Triggered internally at /build/pytorch/torch/csrc/autograd/generated/python_variable_methods.cpp:835.)
========= 1 failed, 2019 passed, 65 skipped, 193 deselected in 51.23s ==========</pre>

python313Packages.onnxconverter-common
<pre>    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1026, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/5r6vyqcgclmnirjs7b5y269qk37rgkv5-python3.13-onnxconverter-common-1.15.0/lib/python3.13/site-packages/onnxconverter_common/__init__.py&quot;, line 20, in &lt;module&gt;
    from .onnx_ops import *  # noqa F403
    ^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/5r6vyqcgclmnirjs7b5y269qk37rgkv5-python3.13-onnxconverter-common-1.15.0/lib/python3.13/site-packages/onnxconverter_common/onnx_ops.py&quot;, line 12, in &lt;module&gt;
    from onnx.mapping import NP_TYPE_TO_TENSOR_TYPE
ModuleNotFoundError: No module named &#x27;onnx.mapping&#x27;</pre>

python313Packages.pytorch-pfn-extras
<pre>    def state_dict(self) -&gt; Dict[str, Any]:
        self._add_deferred_values()
        state = {}
        try:
            # Save the stats as python scalars in order to avoid
            # different device errors when loading them back
            state = {
&gt;               &quot;_x&quot;: float(self._x),
                      ^^^^^^^^^^^^^^
                &quot;_x2&quot;: float(self._x2),
                &quot;_n&quot;: int(self._n),
            }
E           UserWarning: Converting a tensor with requires_grad=True to a scalar may lead to unexpected behavior.
E           Consider using tensor.detach() first. (Triggered internally at /build/pytorch/torch/csrc/autograd/generated/python_variable_methods.cpp:835.)

pytorch_pfn_extras/reporting.py:360: UserWarning
=========================== short test summary info ============================
FAILED tests/pytorch_pfn_extras_tests/test_reporter.py::test_serialize_tensor_with_grad - UserWarning: Converting a tensor with requires_grad=True to a scalar may lead to unexpected behavior.
Consider using tensor.detach() first. (Triggered internally at /build/pytorch/torch/csrc/autograd/generated/python_variable_methods.cpp:835.)
========= 1 failed, 2018 passed, 65 skipped, 194 deselected in 48.48s ==========</pre>
