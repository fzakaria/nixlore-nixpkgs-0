From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: 1.24.4 -> 1.26.0
Date: Sun, 24 May 2026 13:55:21 +0000
Message-ID: <523244.c4528936294@nixpkgs.nixlore.dev>
In-Reply-To: <523244@nixpkgs.nixlore.dev>
References: <523244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523244#issuecomment-4528936294
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 523244`
Commit: `4b8c9d7df42c652d2dac2824841f3667059ddc48`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.torchrl
- vcmi

  :white_check_mark: 170 packages built:

- adoptopenjdk-icedtea-web
- aider-chat-full
- aider-chat-with-help
- aitrack
- alpaca
- babeldoc
- calibre
- calibre-no-speech
- colmap
- colmapWithCuda
- convertx
- crewai (python313Packages.crewai)
- crow-translate
- deface
- exo
- firefox-beta-unwrapped
- firefox-devedition-unwrapped
- firefox-unwrapped
- firefoxpwa-unwrapped
- fotema
- frigate
- hieroglyphic
- hns
- hyprwhspr-rs
- icm
- ieda
- immich-machine-learning
- kikoplay
- lacus
- libretranslate (python313Packages.libretranslate)
- librewolf-unwrapped
- livecaptions
- maa-assistant-arknights
- maa-cli
- magika (python313Packages.magika)
- magika-cli
- markitdown-mcp
- minari (python313Packages.minari)
- monado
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
- python313Packages.clu
- python313Packages.deepface
- python313Packages.distrax
- python313Packages.dm-sonnet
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
- python313Packages.lerobot
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llm-sentence-transformers
- python313Packages.manifest-ml
- python313Packages.markitdown
- python313Packages.minisbd
- python313Packages.mmcv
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
- python313Packages.shimmy
- python313Packages.skrl
- python313Packages.speechrecognition
- python313Packages.stable-baselines3
- python313Packages.tami4edgeapi
- python313Packages.tensorflow-probability
- python313Packages.tf2onnx
- python313Packages.tianshou
- python313Packages.tinygrad
- python313Packages.translatehtml
- python313Packages.txtai
- ultralytics (python313Packages.ultralytics)
- python313Packages.unstructured-inference
- python313Packages.vmas
- python313Packages.vqgan-jax
- python313Packages.waymax
- whisperx (python313Packages.whisperx)
- python314Packages.amd-quark
- python314Packages.chromadb
- python314Packages.crewai
- python314Packages.fastembed
- python314Packages.faster-whisper
- python314Packages.gliner
- python314Packages.helium
- python314Packages.insightface
- python314Packages.lacuscore
- python314Packages.langchain-chroma
- python314Packages.langchain-huggingface
- python314Packages.llm-sentence-transformers
- python314Packages.magika
- python314Packages.manifest-ml
- python314Packages.markitdown
- python314Packages.minisbd
- python314Packages.mmcv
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
- python314Packages.tinygrad
- python314Packages.txtai
- python314Packages.ultralytics
- python314Packages.unstructured-inference
- python314Packages.whisperx
- rabbit-ng
- rapidraw
- rembg
- seagoat
- sherpa-onnx
- sitespeed-io
- tests.home-assistant-components.tami4
- thunderbird-unwrapped (thunderbird-latest-unwrapped, thunderbirdPackages.thunderbird, thunderbirdPackages.thunderbird-latest)
- unbook
- unstructured-api
- vectorcode
- vimPlugins.vectorcode-nvim
- voxtype-onnx
- vtk_9_6
- whisper-ctranslate2
- wyoming-faster-whisper
- wyoming-piper
