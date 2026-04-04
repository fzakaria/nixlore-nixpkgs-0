From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnx: enable ONNX_ML
Date: Sat, 04 Apr 2026 22:11:27 +0000
Message-ID: <505958.c4187829068@nixpkgs.nixlore.dev>
In-Reply-To: <505958@nixpkgs.nixlore.dev>
References: <505958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505958#issuecomment-4187829068
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 505958`
Commit: `d31cf4a3206f72382dd5bd5a53917274be56d4d5`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python313Packages.torchrl
- python313Packages.torchrl.dist
- python313Packages.unsloth
- python313Packages.unsloth-zoo
- python313Packages.unsloth-zoo.dist
- python313Packages.unsloth.dist

  :white_check_mark: 347 packages built:

- adoptopenjdk-icedtea-web
- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- aitrack
- alpaca
- babeldoc
- babeldoc.dist
- calibre
- calibre-no-speech
- colmap
- colmapWithCuda
- convertx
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
- firefoxpwa-unwrapped
- fotema
- frigate
- hieroglyphic
- hns
- hns.dist
- hyprwhspr-rs
- ieda
- immich-machine-learning
- immich-machine-learning.dist
- kikoplay
- lacus
- lacus.dist
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- librewolf-unwrapped
- librewolf-unwrapped.debug
- livecaptions
- maa-assistant-arknights
- maa-cli
- magika (python313Packages.magika)
- magika-cli
- magika.dist (python313Packages.magika.dist)
- markitdown-mcp
- markitdown-mcp.dist
- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
- monado
- newelle
- obs-studio-plugins.obs-backgroundremoval
- onnx
- onnx.dist
- onnxruntime
- onnxruntime.debug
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
- python313Packages.ale-py
- python313Packages.ale-py.dist
- python313Packages.amd-quark
- python313Packages.amd-quark.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.argostranslate
- python313Packages.argostranslate.dist
- python313Packages.arviz
- python313Packages.arviz.dist
- python313Packages.bambi
- python313Packages.bambi.dist
- python313Packages.brax
- python313Packages.brax.dist
- python313Packages.chromadb
- python313Packages.chromadb.dist
- python313Packages.clu
- python313Packages.clu.dist
- python313Packages.corner
- python313Packages.corner.dist
- python313Packages.deepface
- python313Packages.deepface.dist
- python313Packages.distrax
- python313Packages.distrax.dist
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
- python313Packages.flowjax
- python313Packages.flowjax.dist
- python313Packages.gliner
- python313Packages.gliner.dist
- python313Packages.gymnasium
- python313Packages.gymnasium.dist
- python313Packages.helium
- python313Packages.helium.dist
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
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma.dist
- python313Packages.llm-sentence-transformers
- python313Packages.llm-sentence-transformers.dist
- python313Packages.manifest-ml
- python313Packages.manifest-ml.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist
- python313Packages.minisbd
- python313Packages.minisbd.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mtcnn
- python313Packages.mtcnn.dist
- python313Packages.numpyro
- python313Packages.numpyro.dist
- python313Packages.nutpie
- python313Packages.nutpie.dist
- python313Packages.onnx
- python313Packages.onnx-asr
- python313Packages.onnx-asr.dist
- python313Packages.onnx-ir
- python313Packages.onnx-ir.dist
- python313Packages.onnx.dist
- python313Packages.onnxconverter-common
- python313Packages.onnxconverter-common.dist
- python313Packages.onnxmltools
- python313Packages.onnxmltools.dist
- python313Packages.onnxruntime
- python313Packages.onnxruntime-tools
- python313Packages.onnxruntime-tools.dist
- python313Packages.onnxruntime.dist
- python313Packages.onnxscript
- python313Packages.onnxscript.dist
- python313Packages.onnxslim
- python313Packages.onnxslim.dist
- python313Packages.optimum-onnx
- python313Packages.optimum-onnx.dist
- python313Packages.pettingzoo
- python313Packages.pettingzoo.dist
- python313Packages.piper-phonemize
- python313Packages.piper-phonemize.dist
- python313Packages.pymc
- python313Packages.pymc.dist
- python313Packages.pypasser
- python313Packages.pypasser.dist
- python313Packages.pytensor
- python313Packages.pytensor.dist
- python313Packages.pytorch-pfn-extras
- python313Packages.pytorch-pfn-extras.dist
- python313Packages.rapidocr
- python313Packages.rapidocr-onnxruntime
- python313Packages.rapidocr-onnxruntime.dist
- python313Packages.rapidocr.dist
- python313Packages.rembg
- python313Packages.rembg.dist
- python313Packages.retinaface
- python313Packages.retinaface.dist
- python313Packages.rlax
- python313Packages.rlax.dist
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- python313Packages.sherpa-onnx
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.skl2onnx
- python313Packages.skl2onnx.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- python313Packages.speechrecognition
- python313Packages.speechrecognition.dist
- python313Packages.stable-baselines3
- python313Packages.stable-baselines3.dist
- python313Packages.tami4edgeapi
- python313Packages.tami4edgeapi.dist
- python313Packages.tensorflow-probability
- python313Packages.tensorflow-probability.dist
- python313Packages.tf2onnx
- python313Packages.tf2onnx.dist
- python313Packages.tianshou
- python313Packages.tianshou.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.torchtitan
- python313Packages.torchtitan.dist
- python313Packages.translatehtml
- python313Packages.translatehtml.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.tyro
- python313Packages.tyro.dist
- ultralytics (python313Packages.ultralytics)
- ultralytics.dist (python313Packages.ultralytics.dist)
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python313Packages.vmas
- python313Packages.vmas.dist
- python313Packages.vqgan-jax
- python313Packages.vqgan-jax.dist
- python313Packages.waymax
- python313Packages.waymax.dist
- python314Packages.amd-quark
- python314Packages.amd-quark.dist
- python314Packages.chromadb
- python314Packages.chromadb.dist
- python314Packages.crewai
- python314Packages.crewai.dist
- python314Packages.fastembed
- python314Packages.fastembed.dist
- python314Packages.faster-whisper
- python314Packages.faster-whisper.dist
- python314Packages.gliner
- python314Packages.gliner.dist
- python314Packages.helium
- python314Packages.helium.dist
- python314Packages.insightface
- python314Packages.insightface.dist
- python314Packages.lacuscore
- python314Packages.lacuscore.dist
- python314Packages.langchain-chroma
- python314Packages.langchain-chroma.dist
- python314Packages.langchain-huggingface
- python314Packages.langchain-huggingface.dist
- python314Packages.llm-sentence-transformers
- python314Packages.llm-sentence-transformers.dist
- python314Packages.magika
- python314Packages.magika.dist
- python314Packages.manifest-ml
- python314Packages.manifest-ml.dist
- python314Packages.markitdown
- python314Packages.markitdown.dist
- python314Packages.minisbd
- python314Packages.minisbd.dist
- python314Packages.mmcv
- python314Packages.mmcv.dist
- python314Packages.onnx
- python314Packages.onnx-asr
- python314Packages.onnx-asr.dist
- python314Packages.onnx-ir
- python314Packages.onnx-ir.dist
- python314Packages.onnx.dist
- python314Packages.onnxconverter-common
- python314Packages.onnxconverter-common.dist
- python314Packages.onnxmltools
- python314Packages.onnxmltools.dist
- python314Packages.onnxruntime
- python314Packages.onnxruntime-tools
- python314Packages.onnxruntime-tools.dist
- python314Packages.onnxruntime.dist
- python314Packages.onnxscript
- python314Packages.onnxscript.dist
- python314Packages.onnxslim
- python314Packages.onnxslim.dist
- python314Packages.optimum-onnx
- python314Packages.optimum-onnx.dist
- python314Packages.piper-phonemize
- python314Packages.piper-phonemize.dist
- python314Packages.pypasser
- python314Packages.pypasser.dist
- python314Packages.pytorch-pfn-extras
- python314Packages.pytorch-pfn-extras.dist
- python314Packages.rapidocr
- python314Packages.rapidocr-onnxruntime
- python314Packages.rapidocr-onnxruntime.dist
- python314Packages.rapidocr.dist
- python314Packages.rembg
- python314Packages.rembg.dist
- python314Packages.sentence-transformers
- python314Packages.sentence-transformers.dist
- python314Packages.sherpa-onnx
- python314Packages.skl2onnx
- python314Packages.skl2onnx.dist
- python314Packages.speechrecognition
- python314Packages.speechrecognition.dist
- python314Packages.tami4edgeapi
- python314Packages.tami4edgeapi.dist
- python314Packages.tinygrad
- python314Packages.tinygrad.dist
- python314Packages.txtai
- python314Packages.txtai.dist
- python314Packages.ultralytics
- python314Packages.ultralytics.dist
- python314Packages.unstructured-inference
- python314Packages.unstructured-inference.dist
- rabbit-ng
- rabbit-ng.dist
- rapidraw
- rembg
- rembg.dist
- rocmPackages.migraphx
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip)
- seagoat
- seagoat.dist
- sherpa-onnx
- sherpa-onnx.debug
- sherpa-onnx.python
- sitespeed-io
- tests.home-assistant-component-tests.tami4
- thunderbird-unwrapped (thunderbird-latest-unwrapped, thunderbirdPackages.thunderbird, thunderbirdPackages.thunderbird-latest)
- thunderbird-unwrapped.debug (thunderbird-latest-unwrapped.debug, thunderbirdPackages.thunderbird-latest.debug, thunderbirdPackages.thunderbird.debug)
- thunderbird-unwrapped.symbols (thunderbird-latest-unwrapped.symbols, thunderbirdPackages.thunderbird-latest.symbols, thunderbirdPackages.thunderbird.symbols)
- unbook
- unstructured-api
- vcmi
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim
- voxtype-onnx
- vtk_9_6
- wyoming-faster-whisper
- wyoming-faster-whisper.dist
- wyoming-piper
- wyoming-piper.dist

---

Error logs: `x86_64-linux`

python313Packages.unsloth-zoo
<pre>  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/qci6s2bmvk8zadq71rwr90dg28mw70xf-python3.13-unsloth-zoo-2026.3.4/lib/python3.13/site-packages/unsloth_zoo/__init__.py&quot;, line 284, in &lt;module&gt;
    from .temporary_patches import (
        encode_conversations_with_harmony,
    )
  File &quot;/nix/store/qci6s2bmvk8zadq71rwr90dg28mw70xf-python3.13-unsloth-zoo-2026.3.4/lib/python3.13/site-packages/unsloth_zoo/temporary_patches/__init__.py&quot;, line 22, in &lt;module&gt;
    from .gpt_oss import *
  File &quot;/nix/store/qci6s2bmvk8zadq71rwr90dg28mw70xf-python3.13-unsloth-zoo-2026.3.4/lib/python3.13/site-packages/unsloth_zoo/temporary_patches/gpt_oss.py&quot;, line 1125, in &lt;module&gt;
    device_memory = torch.cuda.memory.mem_get_info(0)[-1]
                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^
  File &quot;/nix/store/abhws7jn1517m2541nsj6hs22jsb7x3d-python3.13-torch-2.11.0/lib/python3.13/site-packages/torch/cuda/memory.py&quot;, line 842, in mem_get_info
    return torch.cuda.cudart().cudaMemGetInfo(device)
           ~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/abhws7jn1517m2541nsj6hs22jsb7x3d-python3.13-torch-2.11.0/lib/python3.13/site-packages/torch/cuda/__init__.py&quot;, line 555, in cudart
    _lazy_init()
    ~~~~~~~~~~^^
  File &quot;/nix/store/abhws7jn1517m2541nsj6hs22jsb7x3d-python3.13-torch-2.11.0/lib/python3.13/site-packages/torch/cuda/__init__.py&quot;, line 471, in _lazy_init
    raise AssertionError(&quot;Torch not compiled with CUDA enabled&quot;)
AssertionError: Torch not compiled with CUDA enabled</pre>
