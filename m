From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] level-zero: 1.32.0 -> 1.34.0, intel-graphics-compiler: 2.40.13 -> 2.42.6, intel-compute-runtime: 26.31.39395.13 -> 26.40.40196.8
Date: Fri, 06 Nov 2026 00:58:17 +0000
Message-ID: <583509.c6673722457@nixpkgs.nixlore.dev>
In-Reply-To: <583509@nixpkgs.nixlore.dev>
References: <583509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583509#issuecomment-6673722457
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 583509`
Commit: `5ecfac45aef58ae91e7fd4946d2956795963d6ea`

---
### `x86_64-linux`

  ❌ 11 packages failed to build:

- ieda
- piper-phonemize
- crewai
- python313Packages.crewai
- python313Packages.piper-phonemize
- python313Packages.mmcv
- python313Packages.tinygrad
- python314Packages.crewai
- python314Packages.piper-phonemize
- python314Packages.tinygrad
- python314Packages.mmcv

  ✅ 227 packages built:

- aitrack
- crow-translate
- credsweeper
- blender-oneapi
- calibre-no-speech
- colmap
- adoptopenjdk-icedtea-web
- firefoxpwa-unwrapped
- eyewitness
- docling
- generic-sycl-components
- firefox-devedition-unwrapped
- firefox-esr-unwrapped (firefox-esr-153-unwrapped)
- handy
- hyprwhspr-rs
- icm
- intel-compute-runtime
- intel-compute-runtime-legacy1
- intel-graphics-compiler
- intel-llvm
- intel-npu-driver
- intel-oneapi-toolkit
- intelLlvmStdenv
- colmapWithCuda
- hieroglyphic
- level-zero
- deface
- hns
- livecaptions
- fotema
- llama-cpp-sycl
- maa-assistant-arknights
- maa-cli
- magika
- magika-cli
- lms
- docling-serve
- monado
- murmure
- kikoplay
- obs-studio-plugins.obs-backgroundremoval
- ollaya
- oneMath
- onedpl
- onnxruntime
- immich-machine-learning
- openseeface
- calibre
- openvino
- openvino-genai
- openvino-tokenizers
- firefox-unwrapped
- newelle
- markitdown
- piper-tts
- librewolf-unwrapped
- libretranslate
- frigate
- lacus
- python313Packages.ai-edge-litert
- owocr
- open-webui
- markitdown-mcp
- opentrack
- python313Packages.ale-py
- python313Packages.credsweeper
- python313Packages.botorch
- python313Packages.argostranslate
- python313Packages.chromadb
- python313Packages.amd-quark
- python313Packages.deepface
- convertx
- python313Packages.docling
- python313Packages.docling-mcp
- python313Packages.docling-slim
- python313Packages.edward
- python313Packages.daft
- python313Packages.docling-serve
- python313Packages.faster-whisper
- python313Packages.flax
- python313Packages.evosax
- python313Packages.fastembed
- python313Packages.gliner
- python313Packages.helium
- python313Packages.insightface
- python313Packages.keras
- alpaca
- python313Packages.gymnasium
- python313Packages.langchain-huggingface
- python313Packages.ax-platform
- python313Packages.lerobot
- python313Packages.lacuscore
- python313Packages.flowjax
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.magika
- python313Packages.manifest-ml
- python313Packages.dm-sonnet
- python313Packages.markitdown
- python313Packages.minisbd
- python313Packages.brax
- python313Packages.mtcnn
- python313Packages.distrax
- python313Packages.llm-sentence-transformers
- python313Packages.nvidia-modelopt
- python313Packages.onnx-asr
- python313Packages.onnx-graphsurgeon
- python313Packages.onnx-ir
- python313Packages.onnxruntime
- python313Packages.onnxscript
- python313Packages.openvino
- python313Packages.openvino-genai
- python313Packages.openvino-tokenizers
- python313Packages.minari
- python313Packages.pettingzoo
- python313Packages.optuna-dashboard
- python313Packages.numpyro
- python313Packages.pyopenjtalk-plus
- python313Packages.rapidocr
- python313Packages.rapidocr-onnxruntime
- python313Packages.rembg
- python313Packages.retina-face
- python313Packages.rlax
- python313Packages.sentence-transformers
- python313Packages.rsl-rl-lib
- python313Packages.sherpa-onnx
- python313Packages.llama-index-readers-docling
- python313Packages.stable-baselines3
- python313Packages.speechrecognition
- python313Packages.tami4edgeapi
- python313Packages.shimmy
- python313Packages.tensorflow-probability
- python313Packages.tf2onnx
- python313Packages.pypasser
- python313Packages.torchlensmaker
- python313Packages.libretranslate
- python313Packages.ultralytics
- python313Packages.tianshou
- python313Packages.nutpie
- python313Packages.waymax
- python313Packages.syne-tune
- python314Packages.ai-edge-litert
- python313Packages.skrl
- python314Packages.amd-quark
- python313Packages.translatehtml
- python313Packages.argos-translate-files
- python314Packages.chromadb
- python313Packages.cleanlab
- python313Packages.unstructured-inference
- python313Packages.whisperx
- python313Packages.bambi
- python314Packages.credsweeper
- python314Packages.argostranslate
- python313Packages.vmas
- python313Packages.torchrl
- python314Packages.faster-whisper
- python314Packages.gliner
- python314Packages.fastembed
- python314Packages.insightface
- python314Packages.docling-slim
- python314Packages.langchain-chroma
- python314Packages.lacuscore
- python314Packages.libretranslate
- python314Packages.langchain-huggingface
- python314Packages.daft
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llm-sentence-transformers
- python314Packages.magika
- python314Packages.manifest-ml
- python314Packages.llama-index-readers-docling
- python314Packages.minisbd
- python314Packages.nvidia-modelopt
- python314Packages.onnx-asr
- python314Packages.onnx-graphsurgeon
- python314Packages.onnx-ir
- python314Packages.onnxruntime
- python314Packages.onnxscript
- python314Packages.openvino
- python314Packages.openvino-genai
- python314Packages.openvino-tokenizers
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.pyopenjtalk-plus
- python314Packages.rapidocr
- python314Packages.rapidocr-onnxruntime
- python314Packages.rembg
- python314Packages.markitdown
- python314Packages.rsl-rl-lib
- python314Packages.sherpa-onnx
- python314Packages.tami4edgeapi
- python314Packages.pypasser
- python313Packages.clu
- python314Packages.docling
- python314Packages.torchlensmaker
- python314Packages.speechrecognition
- rabbit-ng
- python314Packages.ultralytics
- python314Packages.unstructured-inference
- rclip
- sherpa-onnx
- seagoat
- python314Packages.argos-translate-files
- python314Packages.whisperx
- thunderbird-esr-unwrapped (thunderbirdPackages.thunderbird-153, thunderbirdPackages.thunderbird-esr, thunderbird-153-unwrapped)
- thunderbird-unwrapped (thunderbird-latest-unwrapped, thunderbirdPackages.thunderbird, thunderbirdPackages.thunderbird-latest)
- ultralytics
- unified-memory-framework
- python313Packages.langchain-chroma
- rapidraw
- sitespeed-io
- voxtype-onnx
- unbook
- whisperx
- wyoming-faster-whisper
- wyoming-piper
- whisper-ctranslate2
- vcmi
- python314Packages.docling-serve
- python314Packages.sentence-transformers
- vtk_9_6
- python314Packages.llama-index-vector-stores-chroma
- python313Packages.docling-jobkit
- python314Packages.helium
- unstructured-api
- python314Packages.translatehtml
- paperless-ngx
- tests.home-assistant-components.tami4

---

Error logs: `x86_64-linux`

ieda
<pre>   66 |   assert(reinterpret_cast&lt;uintptr_t&gt;(p) % Alignment == 0 &amp;&amp;
      |                           ^~~~~~~~~
/build/iEDA-src-0.1.0-unstable-2025-12-23/src/third_party/abseil-cpp/absl/container/internal/container_memory.h:31:1: note: &#x27;uintptr_t&#x27; is defined in header &#x27;&lt;cstdint&gt;&#x27;; this is probably fixable by adding &#x27;#include &lt;cstdint&gt;&#x27;
   30 | #include &quot;absl/utility/utility.h&quot;
  +++ |+#include &lt;cstdint&gt;
   31 |
/build/iEDA-src-0.1.0-unstable-2025-12-23/src/third_party/abseil-cpp/absl/container/internal/container_memory.h:66:3: error: expected primary-expression before &#x27;void&#x27; [-Wtemplate-body]
   66 |   assert(reinterpret_cast&lt;uintptr_t&gt;(p) % Alignment == 0 &amp;&amp;
      |   ^~~~~~
/build/iEDA-src-0.1.0-unstable-2025-12-23/src/third_party/abseil-cpp/absl/container/internal/container_memory.h:66:3: error: expected &#x27;:&#x27; before &#x27;void&#x27; [-Wtemplate-body]
/build/iEDA-src-0.1.0-unstable-2025-12-23/src/third_party/abseil-cpp/absl/container/internal/container_memory.h:66:3: error: expected primary-expression before &#x27;void&#x27; [-Wtemplate-body]
/build/iEDA-src-0.1.0-unstable-2025-12-23/src/third_party/abseil-cpp/absl/container/internal/container_memory.h:66:3: error: expected &#x27;)&#x27; before &#x27;void&#x27; [-Wtemplate-body]
   66 |   assert(reinterpret_cast&lt;uintptr_t&gt;(p) % Alignment == 0 &amp;&amp;
      |   ^~~~~~
[264/1238] Building CXX object src/third_party/abseil-cpp/absl/strings/CMakeFiles/absl_cord.dir/cord.cc.o
[265/1238] Building CXX object src/database/manager/builder/lef_builder/CMakeFiles/lef_builder.dir/property_parser/cutlayer_parser.cpp.o
[266/1238] Building CXX object src/database/manager/parser/liberty/CMakeFiles/liberty.dir/LibParserRustC.cc.o
[267/1238] Building CXX object src/database/manager/builder/lef_builder/CMakeFiles/lef_builder.dir/property_parser/routinglayer_parser.cpp.o
[268/1238] Building CXX object src/database/manager/parser/liberty/CMakeFiles/liberty.dir/Lib.cc.o
ninja: build stopped: subcommand failed.</pre>

piper-phonemize
<pre>/build/source/src/test.cpp: In function &#x27;int main(int, char**)&#x27;:
/build/source/src/test.cpp:122:20: error: use of deleted function &#x27;std::basic_ostream&lt;char, _Traits&gt;&amp; std::operator&lt;&lt;(basic_ostream&lt;char, _Traits&gt;&amp;, char32_t) [with _Traits = char_traits&lt;char&gt;]&#x27;
  122 |       std::cerr &lt;&lt; phoneme &lt;&lt; &quot; &quot;;
      |                    ^~~~~~~
In file included from /nix/store/xpaz3fi6ibqxb9sla4gjlp0c82v566y8-gcc-16.2.0/include/c++/16.2.0/ostream:42,
                 from /nix/store/xpaz3fi6ibqxb9sla4gjlp0c82v566y8-gcc-16.2.0/include/c++/16.2.0/iostream:43,
                 from /build/source/src/test.cpp:1:
/nix/store/xpaz3fi6ibqxb9sla4gjlp0c82v566y8-gcc-16.2.0/include/c++/16.2.0/bits/ostream.h:682:5: note: declared here
  682 |     operator&lt;&lt;(basic_ostream&lt;char, _Traits&gt;&amp;, char32_t) = delete;
      |     ^~~~~~~~
/build/source/src/test.cpp:122:20: note: use &#x27;8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/C_002b_002b-Dialect-Options.html#index-fdiagnostics-all-candidates-fdiagnostics-all-candidates8;;&#x27; to display considered candidates
  122 |       std::cerr &lt;&lt; phoneme &lt;&lt; &quot; &quot;;
      |                    ^~~~~~~
make[2]: *** [CMakeFiles/test_piper_phonemize.dir/build.make:79: CMakeFiles/test_piper_phonemize.dir/src/test.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:157: CMakeFiles/test_piper_phonemize.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 90%] Linking CXX executable piper_phonemize
[ 90%] Built target piper_phonemize_exe
make: *** [Makefile:146: all] Error 2</pre>

crewai
<pre>    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/agents/test_a2a_trust_completion_status.py::test_trust_remote_completion_status_true_returns_directly - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/agents/test_a2a_trust_completion_status.py::test_trust_remote_completion_status_false_continues_conversation - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/agents/test_a2a_trust_completion_status.py::test_default_trust_remote_completion_status_is_false - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/mcp/test_client_connect_auth.py::test_connect_cancelled_during_initialize_recovers_auth_on_transport_unwind - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_raises_authentication_error_for_401 - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_raises_authentication_error_for_403 - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_raises_http_error_for_non_auth_status - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_classifies_mixed_exception_group - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_cancelled_on_enter_recovers_auth_on_exit - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_timeout_recovers_auth_on_exit - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/agents/test_agent_a2a_wrapping.py::test_agent_with_a2a_creates_successfully - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/agents/test_agent_a2a_wrapping.py::test_wrapper_is_applied_differently_per_instance - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
ERROR tests/a2a/test_a2a_integration.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
ERROR tests/a2a/utils/test_agent_card.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
ERROR tests/a2a/utils/test_task.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
==== 12 failed, 3063 passed, 28 skipped, 6410 warnings, 3 errors in 20.38s =====</pre>

python313Packages.crewai
<pre>    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/agents/test_a2a_trust_completion_status.py::test_trust_remote_completion_status_true_returns_directly - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/agents/test_a2a_trust_completion_status.py::test_trust_remote_completion_status_false_continues_conversation - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/agents/test_a2a_trust_completion_status.py::test_default_trust_remote_completion_status_is_false - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/mcp/test_client_connect_auth.py::test_connect_cancelled_during_initialize_recovers_auth_on_transport_unwind - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/xicrs...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_raises_authentication_error_for_401 - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/xicrs...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_raises_authentication_error_for_403 - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/xicrs...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_raises_http_error_for_non_auth_status - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/xicrs...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_classifies_mixed_exception_group - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/xicrs...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_cancelled_on_enter_recovers_auth_on_exit - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/xicrs...
FAILED tests/agents/test_agent_a2a_wrapping.py::test_agent_with_a2a_creates_successfully - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_timeout_recovers_auth_on_exit - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/xicrs...
FAILED tests/agents/test_agent_a2a_wrapping.py::test_wrapper_is_applied_differently_per_instance - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
ERROR tests/a2a/test_a2a_integration.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
ERROR tests/a2a/utils/test_agent_card.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
ERROR tests/a2a/utils/test_task.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
==== 12 failed, 3063 passed, 28 skipped, 3134 warnings, 3 errors in 17.67s =====</pre>

python313Packages.mmcv
<pre>        with_cuda=with_cuda,
        ^^^^^^^^^^^^^^^^^^^^
        with_sycl=with_sycl)
        ^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/lkq1apmx00ym9svs34n5v358l7zyc55c-python3.13-torch-2.14.1/lib/python3.13/site-packages/torch/utils/cpp_extension.py&quot;, line 2487, in _write_ninja_file_and_compile_objects
    _run_ninja_build(
    ~~~~~~~~~~~~~~~~^
        build_directory,
        ^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        # that failed to build but there isn&#x27;t a good way to get it here.
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        error_prefix=&#x27;Error compiling objects for extension&#x27;)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/lkq1apmx00ym9svs34n5v358l7zyc55c-python3.13-torch-2.14.1/lib/python3.13/site-packages/torch/utils/cpp_extension.py&quot;, line 2923, in _run_ninja_build
    raise RuntimeError(message) from e
RuntimeError: Error compiling objects for extension

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.tinygrad
<pre>E       Max absolute difference among violations: 1.
E       Max relative difference among violations: inf
E        ACTUAL: array([0., 1., 1., 1., 0.], dtype=float32)
E        DESIRED: array([0., 0., 1., 0., 0.], dtype=float32)

test/backend/test_ops.py:52: Exception
=========================== short test summary info ============================
FAILED test/backend/test_ops.py::TestOps::test_pad_replicate_mode - RuntimeError: Calculated output H: 0 W: 5 must be &gt;= 1 in every dimension (input H: 5, W: 5)
FAILED test/backend/test_ops.py::TestOps::test_clip - Exception: backward pass tensor 0 failed shape (5,):
Not equal to tolerance rtol=0.001, atol=0.0001

Mismatched elements: 2 / 5 (40%)
Mismatch at indices:
 [1]: 1.0 (ACTUAL), 0.0 (DESIRED)
 [3]: 1.0 (ACTUAL), 0.0 (DESIRED)
Max absolute difference among violations: 1.
Max relative difference among violations: inf
 ACTUAL: array([0., 1., 1., 1., 0.], dtype=float32)
 DESIRED: array([0., 0., 1., 0., 0.], dtype=float32)
====== 2 failed, 4502 passed, 779 skipped, 33 xfailed in 83.23s (0:01:23) ======</pre>

python314Packages.crewai
<pre>    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/agents/test_a2a_trust_completion_status.py::test_trust_remote_completion_status_true_returns_directly - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/agents/test_a2a_trust_completion_status.py::test_trust_remote_completion_status_false_continues_conversation - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/agents/test_a2a_trust_completion_status.py::test_default_trust_remote_completion_status_is_false - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/mcp/test_client_connect_auth.py::test_connect_cancelled_during_initialize_recovers_auth_on_transport_unwind - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_raises_authentication_error_for_401 - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_raises_authentication_error_for_403 - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_raises_http_error_for_non_auth_status - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_classifies_mixed_exception_group - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_cancelled_on_enter_recovers_auth_on_exit - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_timeout_recovers_auth_on_exit - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/agents/test_agent_a2a_wrapping.py::test_agent_with_a2a_creates_successfully - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/agents/test_agent_a2a_wrapping.py::test_wrapper_is_applied_differently_per_instance - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
ERROR tests/a2a/test_a2a_integration.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
ERROR tests/a2a/utils/test_agent_card.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
ERROR tests/a2a/utils/test_task.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
==== 12 failed, 3063 passed, 28 skipped, 6407 warnings, 3 errors in 18.00s =====</pre>

python314Packages.tinygrad
<pre>E       Max absolute difference among violations: 1.
E       Max relative difference among violations: inf
E        ACTUAL: array([0., 1., 1., 1., 0.], dtype=float32)
E        DESIRED: array([0., 0., 1., 0., 0.], dtype=float32)

test/backend/test_ops.py:52: Exception
=========================== short test summary info ============================
FAILED test/backend/test_ops.py::TestOps::test_pad_replicate_mode - RuntimeError: Calculated output H: 0 W: 5 must be &gt;= 1 in every dimension (input H: 5, W: 5)
FAILED test/backend/test_ops.py::TestOps::test_clip - Exception: backward pass tensor 0 failed shape (5,):
Not equal to tolerance rtol=0.001, atol=0.0001

Mismatched elements: 2 / 5 (40%)
Mismatch at indices:
 [1]: 1.0 (ACTUAL), 0.0 (DESIRED)
 [3]: 1.0 (ACTUAL), 0.0 (DESIRED)
Max absolute difference among violations: 1.
Max relative difference among violations: inf
 ACTUAL: array([0., 1., 1., 1., 0.], dtype=float32)
 DESIRED: array([0., 0., 1., 0., 0.], dtype=float32)
====== 2 failed, 4502 passed, 779 skipped, 33 xfailed in 83.61s (0:01:23) ======</pre>

python314Packages.mmcv
<pre>        with_cuda=with_cuda,
        ^^^^^^^^^^^^^^^^^^^^
        with_sycl=with_sycl)
        ^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/106g4zr7d9kh3pzp1q3a5y28wdpj7q4b-python3.14-torch-2.14.1/lib/python3.14/site-packages/torch/utils/cpp_extension.py&quot;, line 2487, in _write_ninja_file_and_compile_objects
    _run_ninja_build(
    ~~~~~~~~~~~~~~~~^
        build_directory,
        ^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        # that failed to build but there isn&#x27;t a good way to get it here.
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        error_prefix=&#x27;Error compiling objects for extension&#x27;)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/106g4zr7d9kh3pzp1q3a5y28wdpj7q4b-python3.14-torch-2.14.1/lib/python3.14/site-packages/torch/utils/cpp_extension.py&quot;, line 2923, in _run_ninja_build
    raise RuntimeError(message) from e
RuntimeError: Error compiling objects for extension

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
