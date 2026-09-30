From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torchcodec: skip failing test
Date: Wed, 30 Sep 2026 08:25:55 +0000
Message-ID: <568426.c5907252999@nixpkgs.nixlore.dev>
In-Reply-To: <568426@nixpkgs.nixlore.dev>
References: <568426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568426#issuecomment-5907252999
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 568426`
Commit: `6a3590bb67fd78ca42ac3c4478370b5264670f1e`

---
### `x86_64-linux`

  ❌ 4 packages failed to build:

- python313Packages.vllm
- python313Packages.kserve
- python313Packages.torchrl
- vllm

  ✅ 50 packages built:

- python313Packages.encodec
- aider-chat-with-help
- aider-chat-full
- python313Packages.torchaudio
- paperless-ngx
- python313Packages.sentence-transformers
- python313Packages.torchcodec
- python313Packages.pyannote-audio
- python313Packages.lerobot
- python314Packages.encodec
- python313Packages.langchain-huggingface
- python313Packages.manifest-ml
- python314Packages.llama-index-embeddings-huggingface
- python313Packages.torch-audiomentations
- python313Packages.torch-pitch-shift
- python313Packages.speechbrain
- python313Packages.silero-vad
- python314Packages.sentence-transformers
- python313Packages.llama-index-embeddings-huggingface
- python314Packages.daft
- python314Packages.torchcodec
- python314Packages.torchaudio
- python313Packages.daft
- python314Packages.silero-vad
- python314Packages.executorch
- python314Packages.torchcrepe
- python314Packages.speechbrain
- python314Packages.llm-sentence-transformers
- python314Packages.torch-pitch-shift
- python314Packages.torch-audiomentations
- open-webui
- vectorcode
- python313Packages.llm-sentence-transformers
- python314Packages.langchain-huggingface
- python314Packages.manifest-ml
- python313Packages.torchcrepe
- python314Packages.pyannote-audio
- whisper-ctranslate2
- vimPlugins.vectorcode-nvim
- python314Packages.txtai
- python314Packages.whisperx
- python313Packages.whisperx
- whisperx
- python313Packages.txtai
- python313Packages.executorch
- python314Packages.lerobot
- python314Packages.beat-this
- python313Packages.beat-this
- comfyui
- music-assistant

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- music-assistant

  ✅ 45 packages built:

- python313Packages.encodec
- python313Packages.torchaudio
- python313Packages.torchcodec
- python313Packages.silero-vad
- aider-chat-with-help
- aider-chat-full
- python313Packages.torch-pitch-shift
- python313Packages.torch-audiomentations
- python314Packages.encodec
- paperless-ngx
- open-webui
- python314Packages.llama-index-embeddings-huggingface
- python313Packages.sentence-transformers
- python313Packages.daft
- python313Packages.langchain-huggingface
- python314Packages.sentence-transformers
- python314Packages.manifest-ml
- python314Packages.langchain-huggingface
- python314Packages.torch-audiomentations
- python314Packages.torch-pitch-shift
- python314Packages.torchaudio
- python314Packages.torchcodec
- python314Packages.llm-sentence-transformers
- python313Packages.manifest-ml
- python314Packages.daft
- python314Packages.silero-vad
- python313Packages.txtai
- python313Packages.torchcrepe
- python314Packages.txtai
- python314Packages.beat-this
- python314Packages.torchcrepe
- python314Packages.speechbrain
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.lerobot
- python313Packages.llm-sentence-transformers
- python313Packages.speechbrain
- python313Packages.beat-this
- python314Packages.pyannote-audio
- whisperx
- python314Packages.lerobot
- python314Packages.whisperx
- whisper-ctranslate2
- python313Packages.pyannote-audio
- python313Packages.whisperx
- comfyui

---
### `aarch64-darwin`

  ❌ 2 packages failed to build:

- python313Packages.daft
- python314Packages.daft

  ✅ 43 packages built:

- python313Packages.torchcodec
- python313Packages.encodec
- python313Packages.torchaudio
- python313Packages.silero-vad
- python313Packages.beat-this
- python314Packages.encodec
- python314Packages.beat-this
- python314Packages.silero-vad
- python313Packages.torchcrepe
- python313Packages.sentence-transformers
- python314Packages.torchaudio
- python314Packages.torchcodec
- python313Packages.langchain-huggingface
- python314Packages.speechbrain
- python313Packages.manifest-ml
- python313Packages.llm-sentence-transformers
- python314Packages.sentence-transformers
- python313Packages.torch-pitch-shift
- vectorcode
- python314Packages.torchcrepe
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.torch-audiomentations
- python314Packages.torch-audiomentations
- python314Packages.torch-pitch-shift
- python314Packages.llm-sentence-transformers
- python314Packages.llama-index-embeddings-huggingface
- aider-chat-full
- vimPlugins.vectorcode-nvim
- python314Packages.lerobot
- python313Packages.lerobot
- python313Packages.speechbrain
- python314Packages.manifest-ml
- python314Packages.langchain-huggingface
- open-webui
- paperless-ngx
- aider-chat-with-help
- python314Packages.pyannote-audio
- whisperx
- python314Packages.whisperx
- comfyui
- python313Packages.pyannote-audio
- python313Packages.whisperx
- whisper-ctranslate2
