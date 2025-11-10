From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rapidocr-onnxruntime: fix aarch64-linux build
Date: Mon, 10 Nov 2025 01:18:14 +0000
Message-ID: <458575.c3509074433@nixpkgs.nixlore.dev>
In-Reply-To: <458575@nixpkgs.nixlore.dev>
References: <458575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458575#issuecomment-3509074433
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 458575`
Commit: `3f0c046c5b41319aa8d651e054f9349dcc527676`

---
### `x86_64-linux`

  :x: 19 packages failed to build:

- frigate
- python312Packages.lerobot
- python312Packages.lerobot.dist
- python313Packages.brax
- python313Packages.brax.dist
- python313Packages.gliner
- python313Packages.gliner.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- sitespeed-io
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

  :white_check_mark: 293 packages built:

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
- crow-translate
- deface
- deface.dist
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
- home-assistant-component-tests.tami4
- ieda
- immich-machine-learning
- immich-machine-learning.dist
- lacus
- lacus.dist
- librewolf-unwrapped
- librewolf-unwrapped.debug
- livecaptions
- maa-assistant-arknights
- maa-cli
- magika (python313Packages.magika)
- magika.dist (python313Packages.magika.dist)
- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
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
- piper-tts.dist
- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.brax
- python312Packages.brax.dist
- python312Packages.chromadb
- python312Packages.chromadb.dist
- python312Packages.crewai
- python312Packages.crewai.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.deepface
- python312Packages.deepface.dist
- python312Packages.dm-sonnet
- python312Packages.dm-sonnet.dist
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
- python312Packages.mhcflurry
- python312Packages.mhcflurry.dist
- python312Packages.minari
- python312Packages.minari.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mtcnn
- python312Packages.mtcnn.dist
- python312Packages.onnxruntime
- python312Packages.onnxruntime.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.piper-phonemize
- python312Packages.piper-phonemize.dist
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
- python312Packages.torchrl
- python312Packages.torchrl.dist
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
- python313Packages.ale-py
- python313Packages.ale-py.dist
- python313Packages.chromadb
- python313Packages.chromadb.dist
- python313Packages.dalle-mini
- python313Packages.dalle-mini.dist
- python313Packages.deepface
- python313Packages.deepface.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.edward
- python313Packages.edward.dist
- python313Packages.evosax
- python313Packages.evosax.dist
- python313Packages.fastembed
- python313Packages.fastembed.dist
- python313Packages.faster-whisper
- python313Packages.faster-whisper.dist
- python313Packages.flax
- python313Packages.flax.dist
- python313Packages.gymnasium
- python313Packages.gymnasium.dist
- python313Packages.insightface
- python313Packages.insightface.dist
- python313Packages.keras
- python313Packages.keras.dist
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
- python313Packages.mhcflurry
- python313Packages.mhcflurry.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mtcnn
- python313Packages.mtcnn.dist
- python313Packages.onnxruntime
- python313Packages.onnxruntime.dist
- python313Packages.pettingzoo
- python313Packages.pettingzoo.dist
- python313Packages.piper-phonemize
- python313Packages.piper-phonemize.dist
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
- python313Packages.retinaface
- python313Packages.retinaface.dist
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- python313Packages.speechrecognition
- python313Packages.speechrecognition.dist
- python313Packages.stable-baselines3
- python313Packages.stable-baselines3.dist
- python313Packages.tami4edgeapi
- python313Packages.tami4edgeapi.dist
- python313Packages.tf2onnx
- python313Packages.tf2onnx.dist
- python313Packages.tianshou
- python313Packages.tianshou.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.tyro
- python313Packages.tyro.dist
- python313Packages.ultralytics
- python313Packages.ultralytics.dist
- python313Packages.unsloth
- python313Packages.unsloth-zoo
- python313Packages.unsloth-zoo.dist
- python313Packages.unsloth.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python313Packages.vqgan-jax
- python313Packages.vqgan-jax.dist
- python313Packages.waymax
- python313Packages.waymax.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- rapidraw
- rembg
- rembg.dist
- seagoat
- seagoat.dist
- thunderbird-unwrapped (thunderbird-latest-unwrapped, thunderbirdPackages.thunderbird, thunderbirdPackages.thunderbird-latest)
- thunderbird-unwrapped.debug (thunderbird-latest-unwrapped.debug, thunderbirdPackages.thunderbird-latest.debug, thunderbirdPackages.thunderbird.debug)
- thunderbird-unwrapped.symbols (thunderbird-latest-unwrapped.symbols, thunderbirdPackages.thunderbird-latest.symbols, thunderbirdPackages.thunderbird.symbols)
- unbook
- unstructured-api
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wivrn
- wyoming-faster-whisper
- wyoming-faster-whisper.dist
- wyoming-piper
- wyoming-piper.dist

---
### `aarch64-darwin`

  :x: 6 packages failed to build:

- python312Packages.ultralytics
- python312Packages.ultralytics.dist
- python313Packages.gliner
- python313Packages.gliner.dist
- python313Packages.ultralytics
- python313Packages.ultralytics.dist

  :white_check_mark: 136 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- deface
- deface.dist
- lacus
- lacus.dist
- maa-assistant-arknights
- maa-cli
- magika (python313Packages.magika)
- magika.dist (python313Packages.magika.dist)
- onnxruntime
- onnxruntime.dev
- onnxruntime.dist
- openseeface
- piper-phonemize
- piper-tts
- piper-tts.dist
- python312Packages.chromadb
- python312Packages.chromadb.dist
- python312Packages.fastembed
- python312Packages.fastembed.dist
- python312Packages.faster-whisper
- python312Packages.faster-whisper.dist
- python312Packages.gliner
- python312Packages.gliner.dist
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
- python312Packages.piper-phonemize
- python312Packages.piper-phonemize.dist
- python312Packages.pypasser
- python312Packages.pypasser.dist
- python312Packages.pysilero-vad
- python312Packages.pysilero-vad.dist
- python312Packages.rapidocr
- python312Packages.rapidocr-onnxruntime
- python312Packages.rapidocr-onnxruntime.dist
- python312Packages.rapidocr.dist
- python312Packages.sentence-transformers
- python312Packages.sentence-transformers.dist
- python312Packages.speechrecognition
- python312Packages.speechrecognition.dist
- python312Packages.tami4edgeapi
- python312Packages.tami4edgeapi.dist
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python312Packages.whisperx
- python312Packages.whisperx.dist
- python313Packages.chromadb
- python313Packages.chromadb.dist
- python313Packages.fastembed
- python313Packages.fastembed.dist
- python313Packages.faster-whisper
- python313Packages.faster-whisper.dist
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
- python313Packages.piper-phonemize
- python313Packages.piper-phonemize.dist
- python313Packages.pypasser
- python313Packages.pypasser.dist
- python313Packages.pysilero-vad
- python313Packages.pysilero-vad.dist
- python313Packages.rapidocr
- python313Packages.rapidocr-onnxruntime
- python313Packages.rapidocr-onnxruntime.dist
- python313Packages.rapidocr.dist
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- python313Packages.speechrecognition
- python313Packages.speechrecognition.dist
- python313Packages.tami4edgeapi
- python313Packages.tami4edgeapi.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- rapidraw
- seagoat
- seagoat.dist
- unstructured-api
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wyoming-faster-whisper
- wyoming-faster-whisper.dist
- wyoming-piper
- wyoming-piper.dist

---

Error logs: `x86_64-linux`

frigate
<pre>
frigate/test/test_object_detector.py::TestLocalObjectDetector::test_detect_raw_given_tensor_input_should_return_api_detect_raw_result
  /build/frigate-0.16.2-source/frigate/test/test_object_detector.py:47: PydanticDeprecatedSince20: `parse_obj_as` is deprecated. Use `pydantic.TypeAdapter.validate_python` instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.11/migration/
    detector_config=parse_obj_as(DetectorConfig, {&quot;type&quot;: &quot;cpu&quot;, &quot;model&quot;: {}})

frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
  /build/frigate-0.16.2-source/frigate/test/test_object_detector.py:22: PydanticDeprecatedSince20: `parse_obj_as` is deprecated. Use `pydantic.TypeAdapter.validate_python` instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.11/migration/
    test_cfg = parse_obj_as(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED frigate/test/test_http.py::TestHttp::test_recordings - assert []
==== 1 failed, 164 passed, 1 deselected, 1931 warnings in 91.26s (0:01:31) =====</pre>

python312Packages.lerobot
<pre>adding &#x27;lerobot/utils/visualization_utils.py&#x27;
adding &#x27;lerobot-0.4.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;lerobot-0.4.0.dist-info/METADATA&#x27;
adding &#x27;lerobot-0.4.0.dist-info/WHEEL&#x27;
adding &#x27;lerobot-0.4.0.dist-info/entry_points.txt&#x27;
adding &#x27;lerobot-0.4.0.dist-info/top_level.txt&#x27;
adding &#x27;lerobot-0.4.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built lerobot-0.4.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/lerobot-0.4.0...OK
Repacking wheel as ./lerobot-0.4.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for lerobot-0.4.0-py3-none-any.whl
  - av&lt;16.0.0,&gt;=15.0.0 not satisfied by version 16.0.1</pre>

python313Packages.gliner
<pre>  File &quot;/nix/store/9fdbg2zsy8rcmbgf3jiz1zvbqabild3f-python3.13-torch-2.9.0/lib/python3.13/site-packages/torch/jit/_script.py&quot;, line 1437, in script
    ret = _script_impl(
        obj=obj,
    ...&lt;3 lines&gt;...
        example_inputs=example_inputs,
    )
  File &quot;/nix/store/9fdbg2zsy8rcmbgf3jiz1zvbqabild3f-python3.13-torch-2.9.0/lib/python3.13/site-packages/torch/jit/_script.py&quot;, line 1205, in _script_impl
    ast = get_jit_def(obj, obj.__name__)
  File &quot;/nix/store/9fdbg2zsy8rcmbgf3jiz1zvbqabild3f-python3.13-torch-2.9.0/lib/python3.13/site-packages/torch/jit/frontend.py&quot;, line 333, in get_jit_def
    parsed_def = parse_def(fn) if not isinstance(fn, _ParsedDef) else fn
                 ~~~~~~~~~^^^^
  File &quot;/nix/store/9fdbg2zsy8rcmbgf3jiz1zvbqabild3f-python3.13-torch-2.9.0/lib/python3.13/site-packages/torch/_sources.py&quot;, line 127, in parse_def
    py_ast = ast.parse(dedent_src)
  File &quot;/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/ast.py&quot;, line 50, in parse
    return compile(source, filename, mode, flags,
                   _feature_version=feature_version, optimize=optimize)
  File &quot;&lt;unknown&gt;&quot;, line 3
    def c2p_dynamic_expand(c2p_pos, query_layer, relative_pos):
                                                               ^
IndentationError: expected an indented block after function definition on line 3</pre>

python313Packages.lerobot
<pre>adding &#x27;lerobot/utils/utils.py&#x27;
adding &#x27;lerobot/utils/visualization_utils.py&#x27;
adding &#x27;lerobot-0.4.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;lerobot-0.4.0.dist-info/METADATA&#x27;
adding &#x27;lerobot-0.4.0.dist-info/WHEEL&#x27;
adding &#x27;lerobot-0.4.0.dist-info/entry_points.txt&#x27;
adding &#x27;lerobot-0.4.0.dist-info/top_level.txt&#x27;
adding &#x27;lerobot-0.4.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built lerobot-0.4.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/lerobot-0.4.0...OK
Repacking wheel as ./lerobot-0.4.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for lerobot-0.4.0-py3-none-any.whl
  - av&lt;16.0.0,&gt;=15.0.0 not satisfied by version 16.0.1</pre>

python313Packages.torchrl
<pre>SKIPPED [1] test/test_trainer.py:725: torchsnapshot not found
SKIPPED [1] test/test_trainer.py:1021: torchsnapshot not found
SKIPPED [4] test/test_transforms.py:1567: Testing R3M on cuda only
SKIPPED [1] test/test_transforms.py:1634: Testing R3M on cuda only
SKIPPED [8] test/test_transforms.py:1670: Testing R3M on cuda only
SKIPPED [2] test/test_transforms.py:1719: Testing R3M on cuda only
SKIPPED [1] test/test_transforms.py:1771: no dm_control detected
SKIPPED [2] test/test_transforms.py:8938: Testing VIP on cuda only
SKIPPED [4] test/test_transforms.py:8974: Testing VIP on cuda only
SKIPPED [1] test/test_transforms.py:9071: Testing VIP on cuda only
SKIPPED [8] test/test_transforms.py:9161: Testing VIP on cuda only
SKIPPED [2] test/test_transforms.py:9208: Testing VIP on cuda only
SKIPPED [2] test/test_transforms.py:9392: VC1 should run on cuda
SKIPPED [2] test/test_transforms.py:9471: VC1 should run on cuda
SKIPPED [1] test/test_transforms.py:9792: Nested spawned multiprocessed is currently failing in python 3.11. See https://github.com/python/cpython/pull/108568 for info and fix.
SKIPPED [1] test/test_transforms.py:10176: Nested spawned multiprocessed is currently failing in python 3.11. See https://github.com/python/cpython/pull/108568 for info and fix.
SKIPPED [1] test/test_transforms.py:10831: no cuda device found
SKIPPED [1] test/test_transforms.py:11507: no dm_control detected
FAILED test/test_collector.py::TestCollectorGeneric::test_env_that_errors[MultiSyncDataCollector] - ValueError: process object is closed
= 1 failed, 20927 passed, 3055 skipped, 2450 deselected, 82700 warnings in 2969.09s (0:49:29) =</pre>

---

Error logs: `aarch64-darwin`

python312Packages.ultralytics
<pre>: ━━━━━━━━━━━━ 552.3KB 21.6MB/s 0.0s
============================= slowest 30 durations =============================
9.39s call     tests/test_python.py::test_track_stream[yolo11n-obb.pt]
9.04s call     tests/test_python.py::test_track_stream[yolo11n-seg.pt]
8.69s call     tests/test_python.py::test_track_stream[yolo11n-pose.pt]
8.20s call     tests/test_python.py::test_track_stream[yolo11n-grayscale.pt]
5.60s call     tests/test_python.py::test_track_stream[yolo11n.pt]
2.52s call     tests/test_python.py::test_train_ndjson
2.22s call     tests/test_python.py::test_data_utils
1.74s call     tests/test_python.py::test_data_converter
0.51s call     tests/test_python.py::test_model_profile
0.21s call     tests/test_python.py::test_model_forward
0.01s call     tests/test_python.py::test_classify_transforms_train[augmix-0.2-False]
0.01s setup    tests/test_python.py::test_track_stream[yolo11n-cls.pt]
0.01s call     tests/test_python.py::test_nn_modules_block

(17 durations &lt; 0.005s hidden.  Use -vv to show these durations.)
=========================== short test summary info ============================
FAILED tests/test_python.py::test_train_ndjson - RuntimeError: Dataset &#x27;https://github.com/ultralytics/assets/releases/download/v0.0.0/coco8-ndjson.ndjson&#x27; error ❌ No module named &#x27;aiohttp&#x27;
=========== 1 failed, 22 passed, 2 skipped, 47 deselected in 48.81s ============</pre>

python313Packages.gliner
<pre>  File &quot;/nix/store/ij78clg6vc1ggnlc1grba4dxagxargz8-python3.13-torch-2.9.0/lib/python3.13/site-packages/torch/jit/_script.py&quot;, line 1437, in script
    ret = _script_impl(
        obj=obj,
    ...&lt;3 lines&gt;...
        example_inputs=example_inputs,
    )
  File &quot;/nix/store/ij78clg6vc1ggnlc1grba4dxagxargz8-python3.13-torch-2.9.0/lib/python3.13/site-packages/torch/jit/_script.py&quot;, line 1205, in _script_impl
    ast = get_jit_def(obj, obj.__name__)
  File &quot;/nix/store/ij78clg6vc1ggnlc1grba4dxagxargz8-python3.13-torch-2.9.0/lib/python3.13/site-packages/torch/jit/frontend.py&quot;, line 333, in get_jit_def
    parsed_def = parse_def(fn) if not isinstance(fn, _ParsedDef) else fn
                 ~~~~~~~~~^^^^
  File &quot;/nix/store/ij78clg6vc1ggnlc1grba4dxagxargz8-python3.13-torch-2.9.0/lib/python3.13/site-packages/torch/_sources.py&quot;, line 127, in parse_def
    py_ast = ast.parse(dedent_src)
  File &quot;/nix/store/s7ik6dazn4nd2jdg9l36qf5q0z18sjyk-python3-3.13.8/lib/python3.13/ast.py&quot;, line 50, in parse
    return compile(source, filename, mode, flags,
                   _feature_version=feature_version, optimize=optimize)
  File &quot;&lt;unknown&gt;&quot;, line 3
    def c2p_dynamic_expand(c2p_pos, query_layer, relative_pos):
                                                               ^
IndentationError: expected an indented block after function definition on line 3</pre>

python313Packages.ultralytics
<pre>13.25s call     tests/test_python.py::test_track_stream[yolo11n-pose.pt]
10.90s call     tests/test_python.py::test_track_stream[yolo11n.pt]
10.33s call     tests/test_python.py::test_track_stream[yolo11n-grayscale.pt]
2.45s call     tests/test_python.py::test_train_ndjson
2.15s call     tests/test_python.py::test_data_utils
2.10s call     tests/test_python.py::test_data_converter
0.79s call     tests/test_python.py::test_model_profile
0.15s call     tests/test_python.py::test_model_forward
0.01s call     tests/test_python.py::test_classify_transforms_train[augmix-0.2-False]
0.01s call     tests/test_python.py::test_nn_modules_block
0.01s setup    tests/test_python.py::test_track_stream[yolo11n-cls.pt]
0.01s call     tests/test_python.py::test_classify_transforms_train[autoaugment-0.0-True]
0.01s call     tests/test_python.py::test_classify_transforms_train[None-0.0-False]
0.01s call     tests/test_python.py::test_classify_transforms_train[randaugment-0.5-True]

(14 durations &lt; 0.005s hidden.  Use -vv to show these durations.)
=========================== short test summary info ============================
FAILED tests/test_python.py::test_train_ndjson - RuntimeError: Dataset &#x27;https://github.com/ultralytics/assets/releases/download/v0.0.0/coco8-ndjson.ndjson&#x27; error ❌ No module named &#x27;aiohttp&#x27;
====== 1 failed, 22 passed, 2 skipped, 47 deselected in 70.76s (0:01:10) =======
: ━━━━━━━━━━━━ 552.3KB 10.6MB/s 0.1s</pre>
