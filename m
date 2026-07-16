From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: 1.26.0 -> 1.27.1
Date: Thu, 16 Jul 2026 18:31:28 +0000
Message-ID: <541892.c4995311823@nixpkgs.nixlore.dev>
In-Reply-To: <541892@nixpkgs.nixlore.dev>
References: <541892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541892#issuecomment-4995311823
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 541892`
Commit: `513cb1ebd7b746ccf06ca98ae8db433eaf24192a`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- python313Packages.torchrl

  :x: 29 packages failed to build:

- babeldoc
- calibre
- convertx
- crewai (python314Packages.crewai)
- exo
- frigate
- python313Packages.ax-platform
- python313Packages.botorch
- python313Packages.clu
- python313Packages.crewai
- python313Packages.daft
- python313Packages.dm-sonnet
- python313Packages.lerobot
- python313Packages.mmcv
- python313Packages.optuna-dashboard
- python313Packages.shimmy
- python313Packages.syne-tune
- python313Packages.txtai
- python313Packages.vmas
- python314Packages.daft
- python314Packages.mmcv
- python314Packages.tinygrad
- python314Packages.txtai
- seagoat
- tests.home-assistant-components.tami4
- unbook
- vectorcode
- vimPlugins.vectorcode-nvim
- vtk_9_6

  :white_check_mark: 163 packages built:

- adoptopenjdk-icedtea-web
- adscan
- aider-chat-full
- aider-chat-with-help
- aitrack
- alpaca
- calibre-no-speech
- colmap
- colmapWithCuda
- credsweeper (python314Packages.credsweeper)
- crow-translate
- deface
- firefox-beta-unwrapped
- firefox-devedition-unwrapped
- firefox-unwrapped
- firefoxpwa-unwrapped
- fotema
- handy
- hieroglyphic
- hns
- hyprwhspr-rs
- icm
- ieda
- immich-machine-learning
- kikoplay
- lacus
- libretranslate (python314Packages.libretranslate)
- librewolf-unwrapped
- livecaptions
- lms
- maa-assistant-arknights
- maa-cli
- magika (python314Packages.magika)
- magika-cli
- markitdown-mcp
- monado
- murmure
- newelle
- obs-studio-plugins.obs-backgroundremoval
- onnxruntime
- open-webui
- openseeface
- opentrack
- owocr
- piper-phonemize
- piper-tts
- python313Packages.ale-py
- python313Packages.amd-quark
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.bambi
- python313Packages.brax
- python313Packages.chromadb
- python313Packages.cleanlab
- python313Packages.crawl4ai
- python313Packages.credsweeper
- python313Packages.deepface
- python313Packages.distrax
- python313Packages.edward
- python313Packages.evosax
- python313Packages.fastembed
- python313Packages.faster-whisper
- python313Packages.flax
- python313Packages.flowjax
- python313Packages.gliner
- python313Packages.gymnasium
- python313Packages.helium
- python313Packages.insightface
- python313Packages.keras
- python313Packages.lacuscore
- python313Packages.langchain-chroma
- python313Packages.langchain-huggingface
- python313Packages.libretranslate
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llm-sentence-transformers
- python313Packages.magika
- python313Packages.manifest-ml
- python313Packages.markitdown
- python313Packages.minari
- python313Packages.minisbd
- python313Packages.mtcnn
- python313Packages.numpyro
- python313Packages.nutpie
- python313Packages.onnx-asr
- python313Packages.onnx-ir
- python313Packages.onnxruntime
- python313Packages.onnxscript
- python313Packages.pettingzoo
- python313Packages.piper-phonemize
- python313Packages.pymc
- python313Packages.pypasser
- python313Packages.pytensor
- python313Packages.rapidocr
- python313Packages.rapidocr-onnxruntime
- python313Packages.rembg
- python313Packages.retinaface
- python313Packages.rlax
- python313Packages.sentence-transformers
- python313Packages.sherpa-onnx
- python313Packages.skrl
- python313Packages.speechrecognition
- python313Packages.stable-baselines3
- python313Packages.tami4edgeapi
- python313Packages.tensorflow-probability
- python313Packages.tf2onnx
- python313Packages.tianshou
- python313Packages.tinygrad
- python313Packages.translatehtml
- python313Packages.ultralytics
- python313Packages.unstructured-inference
- python313Packages.vqgan-jax
- python313Packages.waymax
- python313Packages.whisperx
- python314Packages.amd-quark
- python314Packages.argos-translate-files
- python314Packages.argostranslate
- python314Packages.chromadb
- python314Packages.crawl4ai
- python314Packages.fastembed
- python314Packages.faster-whisper
- python314Packages.gliner
- python314Packages.helium
- python314Packages.insightface
- python314Packages.lacuscore
- python314Packages.langchain-chroma
- python314Packages.langchain-huggingface
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llama-index-vector-stores-chroma
- python314Packages.llm-sentence-transformers
- python314Packages.manifest-ml
- python314Packages.markitdown
- python314Packages.minisbd
- python314Packages.onnx-asr
- python314Packages.onnx-ir
- python314Packages.onnxruntime
- python314Packages.onnxscript
- python314Packages.piper-phonemize
- python314Packages.pypasser
- python314Packages.rapidocr
- python314Packages.rapidocr-onnxruntime
- python314Packages.rembg
- python314Packages.sentence-transformers
- python314Packages.sherpa-onnx
- python314Packages.speechrecognition
- python314Packages.tami4edgeapi
- python314Packages.translatehtml
- ultralytics (python314Packages.ultralytics)
- python314Packages.unstructured-inference
- whisperx (python314Packages.whisperx)
- rabbit-ng
- rapidraw
- rclip
- rembg
- sherpa-onnx
- sitespeed-io
- thunderbird-unwrapped (thunderbird-latest-unwrapped, thunderbirdPackages.thunderbird, thunderbirdPackages.thunderbird-latest)
- unstructured-api
- vcmi
- voxtype-onnx
- whisper-ctranslate2
- wyoming-faster-whisper
- wyoming-piper

---

Error logs: `x86_64-linux`

babeldoc
<pre>                               ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^
TypeError: _WorkItem.__init__() takes 3 positional arguments but 5 were given
Did not find version 0.5.22 in the output of the command /nix/store/g9drwi67yahkgagv0wyqpdmsmx7hyavp-babeldoc-0.5.22/bin/babeldoc --help
Traceback (most recent call last):
  File &quot;{{storeDir}}/bin/.babeldoc-wrapped&quot;, line 6, in &lt;module&gt;
    from babeldoc.main import cli
  File &quot;{{storeDir}}/lib/python3.14/site-packages/babeldoc/main.py&quot;, line 20, in &lt;module&gt;
    import babeldoc.format.pdf.high_level
  File &quot;{{storeDir}}/lib/python3.14/site-packages/babeldoc/format/pdf/high_level.py&quot;, line 39, in &lt;module&gt;
    from babeldoc.format.pdf.document_il.midend.automatic_term_extractor import (
        AutomaticTermExtractor,
    )
  File &quot;{{storeDir}}/lib/python3.14/site-packages/babeldoc/format/pdf/document_il/midend/automatic_term_extractor.py&quot;, line 15, in &lt;module&gt;
    from babeldoc.format.pdf.document_il.midend.il_translator import Page
  File &quot;{{storeDir}}/lib/python3.14/site-packages/babeldoc/format/pdf/document_il/midend/il_translator.py&quot;, line 45, in &lt;module&gt;
    from babeldoc.utils.priority_thread_pool_executor import PriorityThreadPoolExecutor
  File &quot;{{storeDir}}/lib/python3.14/site-packages/babeldoc/utils/priority_thread_pool_executor.py&quot;, line 28, in &lt;module&gt;
    NULL_ENTRY = (sys.maxsize, _WorkItem(None, None, (), {}))
                               ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^
TypeError: _WorkItem.__init__() takes 3 positional arguments but 5 were given</pre>

calibre
<pre>test_terminal (calibre.test_build.BuildTest.test_terminal) ... ok [0.0 s]
test_tinycss_tokenizer (calibre.test_build.BuildTest.test_tinycss_tokenizer) ... ok [0.0 s]
test_tzdata (calibre.test_build.BuildTest.test_tzdata) ... ok [0.0 s]
test_winutil (calibre.test_build.BuildTest.test_winutil) ... skipped &#x27;winutil is windows only&#x27; [0.0 s]
test_wpd (calibre.test_build.BuildTest.test_wpd) ... skipped &#x27;WPD is windows only&#x27; [0.0 s]
test_zeroconf (calibre.test_build.BuildTest.test_zeroconf) ... ok [2.8 s]
test_forked_map (calibre.utils.forked_map.find_tests.&lt;locals&gt;.TestForkedMap.test_forked_map) ... ok [3.7 s]

======================================================================
ERROR: test_export_import (calibre.db.tests.filesystem.FilesystemTest.test_export_import)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/build/calibre-9.10.0/src/calibre/db/tests/filesystem.py&quot;, line 337, in test_export_import
    raise ValueError(&#x27;FTS indexing did not complete&#x27;)
ValueError: FTS indexing did not complete

----------------------------------------------------------------------
Ran 388 tests in 393.976s

FAILED (errors=1, skipped=11)</pre>

python313Packages.botorch
<pre>SUBFAILED(fixed_feature_type=&#x27;tensor&#x27;, acqf=&#x27;qKnowledgeGradient&#x27;, double=True) test/generation/test_gen.py::TestGenCandidates::test_gen_candidates_with_fixed_features - botorch.exceptions.errors.UnsupportedError: Batch shaped fixed features are...
SUBFAILED(fixed_feature_type=&#x27;tensor&#x27;, acqf=&#x27;LogExpectedImprovement&#x27;, double=True) test/generation/test_gen.py::TestGenCandidates::test_gen_candidates_with_fixed_features - botorch.exceptions.errors.UnsupportedError: Batch shaped fixed features are...
SUBFAILED(fixed_feature_type=&#x27;tensor&#x27;, acqf=&#x27;qExpectedImprovement&#x27;, double=False) test/generation/test_gen.py::TestGenCandidates::test_gen_candidates_with_fixed_features - botorch.exceptions.errors.UnsupportedError: Batch shaped fixed features are...
SUBFAILED(fixed_feature_type=&#x27;tensor&#x27;, acqf=&#x27;qKnowledgeGradient&#x27;, double=False) test/generation/test_gen.py::TestGenCandidates::test_gen_candidates_with_fixed_features - botorch.exceptions.errors.UnsupportedError: Batch shaped fixed features are...
SUBFAILED(fixed_feature_type=&#x27;tensor&#x27;, acqf=&#x27;LogExpectedImprovement&#x27;, double=False) test/generation/test_gen.py::TestGenCandidates::test_gen_candidates_with_fixed_features - botorch.exceptions.errors.UnsupportedError: Batch shaped fixed features are...
FAILED test/models/test_fully_bayesian.py::TestNumpyVersionCheck::test_core_workflow_without_jax - AssertionError: 1 != 0 : Traceback (most recent call last):
FAILED test/models/test_map_saas.py::TestMapSaas::test_emsemble_map_saas - AttributeError: &lt;module &#x27;botorch.generation.gen&#x27; from &#x27;/build/source/botorc...
FAILED test/models/test_map_saas.py::TestMapSaas::test_ensemble_map_saas_state_dict_with_taus - AttributeError: &lt;module &#x27;botorch.generation.gen&#x27; from &#x27;/build/source/botorc...
FAILED test/models/test_map_saas.py::TestMapSaas::test_get_map_saas_model_with_tensor_tau - AttributeError: &lt;module &#x27;botorch.generation.gen&#x27; from &#x27;/build/source/botorc...
SUBFAILED[fit_gpytorch_mll_with_bounds] (dtype=torch.float32) test/models/transforms/test_input.py::TestInputTransforms::test_learned_feature_imputation - AttributeError: &lt;module &#x27;botorch.generation.gen&#x27; from &#x27;/build/source/botorc...
SUBFAILED[fit_gpytorch_mll_with_bounds] (dtype=torch.float64) test/models/transforms/test_input.py::TestInputTransforms::test_learned_feature_imputation - AttributeError: &lt;module &#x27;botorch.generation.gen&#x27; from &#x27;/build/source/botorc...
FAILED test/optim/test_optimize.py::TestAllOptimizers::test_negative_fixed_features - AttributeError: &lt;module &#x27;botorch.generation.gen&#x27; from &#x27;/build/source/botorc...
FAILED test/test_utils/test_mock.py::TestMock::test_decorator - AttributeError: &lt;module &#x27;botorch.generation.gen&#x27; from &#x27;/build/source/botorc...
SUBFAILED[gen_candidates_scipy] test/test_utils/test_mock.py::TestMock::test_mock_optimize_context_manager - AttributeError: &lt;module &#x27;botorch.generation.gen&#x27; from &#x27;/build/source/botorc...
SUBFAILED[scipy_minimize] test/test_utils/test_mock.py::TestMock::test_mock_optimize_context_manager - AttributeError: &lt;module &#x27;botorch.generation.gen&#x27; from &#x27;/build/source/botorc...
SUBFAILED[optimize_acqf] test/test_utils/test_mock.py::TestMock::test_mock_optimize_context_manager - AttributeError: &lt;module &#x27;botorch.generation.gen&#x27; from &#x27;/build/source/botorc...
SUBFAILED[gen_batch_initial_conditions] test/test_utils/test_mock.py::TestMock::test_mock_optimize_context_manager - AttributeError: &lt;module &#x27;botorch.generation.gen&#x27; from &#x27;/build/source/botorc...
FAILED test/test_utils/test_mock.py::TestMock::test_raises_when_unused - AttributeError: &lt;module &#x27;botorch.generation.gen&#x27; from &#x27;/build/source/botorc...
FAILED test/utils/test_evaluation.py::TestEvaluation::test_compute_in_sample_model_fit_metric - AttributeError: &lt;module &#x27;botorch.generation.gen&#x27; from &#x27;/build/source/botorc...
= 22 failed, 1719 passed, 6 skipped, 10 deselected, 933 warnings in 3845.98s (1:04:05) =</pre>

python313Packages.lerobot
<pre>adding &#x27;lerobot/utils/visualization_utils.py&#x27;
adding &#x27;lerobot-0.6.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;lerobot-0.6.0.dist-info/METADATA&#x27;
adding &#x27;lerobot-0.6.0.dist-info/WHEEL&#x27;
adding &#x27;lerobot-0.6.0.dist-info/entry_points.txt&#x27;
adding &#x27;lerobot-0.6.0.dist-info/top_level.txt&#x27;
adding &#x27;lerobot-0.6.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built lerobot-0.6.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/lerobot-0.6.0...OK
Repacking wheel as ./lerobot-0.6.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for lerobot-0.6.0-py3-none-any.whl
  - setuptools&lt;81.0.0,&gt;=71.0.0 not satisfied by version 82.0.1</pre>

python314Packages.tinygrad
<pre>
test/null/test_device.py::TestDevice::test_compiler_autodetect_fallback
test/null/test_device.py::TestDevice::test_env_online
test/null/test_device.py::TestDevice::test_env_overwrite_default_compiler
  /nix/store/16b7qk569x4v836n226vl7kyxlq4ly9f-python3.14-pytest-9.0.3/lib/python3.14/site-packages/_pytest/unraisableexception.py:67: PytestUnraisableExceptionWarning: Exception ignored while calling deallocator &lt;function LLVMCompiler.__del__ at 0x7fff34cbba00&gt;: None

  Traceback (most recent call last):
    File &quot;/build/source/tinygrad/runtime/support/compiler_cpu.py&quot;, line 72, in __del__
      llvm.LLVMDisposePassBuilderOptions(self.pbo)
                                         ^^^^^^^^
  AttributeError: &#x27;CPULLVMCompiler&#x27; object has no attribute &#x27;pbo&#x27;

    warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/amd/test_mockgpu_invalid.py::TestMockGPUInvalidInstruction::test_unsupported_instruction_raises - AssertionError: 46.08566932399117 not less than 9.0 : should exit immediately on emulator exception, took 46.1s
FAILED test/backend/test_jit.py::TestJit::test_approx_jit_timeout - DeadlineExceeded(&#x27;Test took 143868.20ms, which exceeds the deadline of 20000.00ms. If you expect test cases to take this long, you can use @settings(deadline=...) to either set a higher deadline, or to disable it with deadline=None.&#x27;) [single exception in FlakyFailure]
= 2 failed, 4316 passed, 754 skipped, 40 xfailed, 68 warnings in 1391.20s (0:23:11) =</pre>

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

vtk_9_6
<pre>
  Targets not yet defined: usd_m, boost, python, arch, tf, gf, js, trace,
  work, plug, vt, ts, ar, kind, sdf, sdr, pcp, usd, usdGeom, usdVol,
  usdMedia, usdShade, usdLux, usdProc, usdRender, usdHydra, usdRi,
  usdSemantics, usdSkel, usdUI, usdUtils, usdPhysics, usdAbc, usdDraco,
  sdrOsl, usdShaders, vdf, ef, esf, esfUsd, exec, execUsd, execGeom, execIr,
  usdValidation, usdGeomValidators, usdPhysicsValidators, usdShadeValidators,
  usdSkelValidators, usdUtilsValidators, garch, hf, hio, cameraUtil, pxOsd,
  geomUtil, glf, hgi, hgiGL, hgiInterop, hd, hdar, hdGp, hdsi, hdSt, hdx,
  hdStorm, hdEmbree, hioOpenEXR, hioAvif, usdImaging, usdImagingGL,
  usdProcImaging, usdSkelImaging, usdVolImaging, usdAppUtils, usdviewq,
  sdrGlslfx

Call Stack (most recent call first):
  /nix/store/cz5x93hcg8yfv2yf09yim8qjwmfrxyfl-python3.14-openusd-26.05/pxrConfig.cmake:122 (include)
  CMake/vtkModule.cmake:5394 (find_package)
  IO/USD/CMakeLists.txt:4 (vtk_module_find_package)

-- Configuring incomplete, errors occurred!</pre>
