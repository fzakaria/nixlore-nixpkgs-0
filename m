From: "svistoi" <svistoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvino: fixed pybind11 dependency
Date: Sun, 25 Oct 2026 21:40:56 +0000
Message-ID: <576186.c6403691949@nixpkgs.nixlore.dev>
In-Reply-To: <576186@nixpkgs.nixlore.dev>
References: <576186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576186#issuecomment-6403691949
X-GitHub-Login: svistoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 576186`
Commit: `c224639eaa6ce79d689952f86270751a16cca6b1`

---
### `x86_64-linux`

  ❌ 135 packages failed to build:

- adoptopenjdk-icedtea-web
- alpaca
- calibre
- convertx
- deface
- docling
- docling-serve
- eyewitness
- firefox-devedition-unwrapped
- firefox-esr-unwrapped (firefox-esr-153-unwrapped)
- firefox-unwrapped
- firefoxpwa-unwrapped
- frigate
- hns
- ieda
- immich-machine-learning
- lacus
- libretranslate
- librewolf-unwrapped
- markitdown
- markitdown-mcp
- newelle
- owocr
- paperless-ngx
- piper-phonemize
- piper-tts
- python313Packages.ale-py
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.ax-platform
- python313Packages.bambi
- python313Packages.botorch
- python313Packages.cleanlab
- python313Packages.daft
- python313Packages.distrax
- python313Packages.docling
- python313Packages.docling-jobkit
- python313Packages.docling-mcp
- python313Packages.docling-serve
- python313Packages.docling-slim
- python313Packages.fastembed
- python313Packages.faster-whisper
- python313Packages.flowjax
- python313Packages.gliner
- python313Packages.helium
- python313Packages.lacuscore
- python313Packages.langchain-huggingface
- python313Packages.lerobot
- python313Packages.libretranslate
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-readers-docling
- python313Packages.llm-sentence-transformers
- python313Packages.manifest-ml
- python313Packages.markitdown
- python313Packages.minari
- python313Packages.mmcv
- python313Packages.numpyro
- python313Packages.nutpie
- python313Packages.optuna-dashboard
- python313Packages.pettingzoo
- python313Packages.piper-phonemize
- python313Packages.pyopenjtalk-plus
- python313Packages.pypasser
- python313Packages.rembg
- python313Packages.rlax
- python313Packages.sentence-transformers
- python313Packages.sherpa-onnx
- python313Packages.shimmy
- python313Packages.skrl
- python313Packages.speechrecognition
- python313Packages.stable-baselines3
- python313Packages.syne-tune
- python313Packages.tami4edgeapi
- python313Packages.tianshou
- python313Packages.tinygrad
- python313Packages.torchrl
- python313Packages.translatehtml
- python313Packages.unstructured-inference
- python313Packages.vmas
- python313Packages.waymax
- python313Packages.whisperx
- python314Packages.argos-translate-files
- python314Packages.argostranslate
- python314Packages.daft
- python314Packages.docling
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-serve
- python314Packages.docling-slim
- python314Packages.fastembed
- python314Packages.faster-whisper
- python314Packages.gliner
- python314Packages.helium
- python314Packages.lacuscore
- python314Packages.langchain-huggingface
- python314Packages.libretranslate
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llama-index-readers-docling
- python314Packages.llm-sentence-transformers
- python314Packages.manifest-ml
- python314Packages.markitdown
- python314Packages.mmcv
- python314Packages.piper-phonemize
- python314Packages.pyopenjtalk-plus
- python314Packages.pypasser
- python314Packages.rembg
- python314Packages.rsl-rl-lib
- python314Packages.sentence-transformers
- python314Packages.sherpa-onnx
- python314Packages.speechrecognition
- python314Packages.tami4edgeapi
- python314Packages.tinygrad
- python314Packages.torchlensmaker
- python314Packages.translatehtml
- python314Packages.ultralytics
- python314Packages.unstructured-inference
- python314Packages.whisperx
- rabbit-ng
- rapidraw
- rclip
- sherpa-onnx
- sitespeed-io
- tests.home-assistant-components.tami4
- thunderbird-153-unwrapped (thunderbird-esr-unwrapped, thunderbirdPackages.thunderbird-153, thunderbirdPackages.thunderbird-esr)
- thunderbird-unwrapped (thunderbird-latest-unwrapped, thunderbirdPackages.thunderbird, thunderbirdPackages.thunderbird-latest)
- ultralytics
- unbook
- unstructured-api
- vcmi
- voxtype-onnx
- vtk_9_6
- whisper-ctranslate2
- whisperx
- wyoming-faster-whisper
- wyoming-piper

  ✅ 75 packages built:

- aitrack
- babeldoc
- calibre-no-speech
- colmap
- colmapWithCuda
- credsweeper
- crow-translate
- fotema
- handy
- hieroglyphic
- hyprwhspr-rs
- icm
- kikoplay
- livecaptions
- lms
- maa-assistant-arknights
- maa-cli
- magika
- magika-cli
- monado
- murmure
- obs-studio-plugins.obs-backgroundremoval
- ollaya
- onnxruntime
- openseeface
- opentrack
- openvino
- openvino-genai
- openvino-tokenizers
- python313Packages.ai-edge-litert
- python313Packages.amd-quark
- python313Packages.brax
- python313Packages.clu
- python313Packages.credsweeper
- python313Packages.deepface
- python313Packages.dm-sonnet
- python313Packages.edward
- python313Packages.evosax
- python313Packages.flax
- python313Packages.gymnasium
- python313Packages.insightface
- python313Packages.keras
- python313Packages.magika
- python313Packages.minisbd
- python313Packages.mtcnn
- python313Packages.onnx-asr
- python313Packages.onnx-ir
- python313Packages.onnxruntime
- python313Packages.onnxscript
- python313Packages.openvino
- python313Packages.openvino-genai
- python313Packages.openvino-tokenizers
- python313Packages.rapidocr
- python313Packages.rapidocr-onnxruntime
- python313Packages.retina-face
- python313Packages.rsl-rl-lib
- python313Packages.tensorflow-probability
- python313Packages.tf2onnx
- python313Packages.torchlensmaker
- python313Packages.ultralytics
- python314Packages.ai-edge-litert
- python314Packages.amd-quark
- python314Packages.credsweeper
- python314Packages.insightface
- python314Packages.magika
- python314Packages.minisbd
- python314Packages.onnx-asr
- python314Packages.onnx-ir
- python314Packages.onnxruntime
- python314Packages.onnxscript
- python314Packages.openvino
- python314Packages.openvino-genai
- python314Packages.openvino-tokenizers
- python314Packages.rapidocr
- python314Packages.rapidocr-onnxruntime

**edit**
I think I ran out of memory and those errors are spurious.  For example rabbit-ng is in the list but I can build it.
I'll retry nixpkgs-review
```
 nixpkgs-review pr 576186 -p rabbit-ng --no-shell --print-result
```
