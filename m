From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.librosa: skip failing tests on darwin
Date: Fri, 24 Apr 2026 08:54:01 +0000
Message-ID: <513011.c4311888388@nixpkgs.nixlore.dev>
In-Reply-To: <513011@nixpkgs.nixlore.dev>
References: <513011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513011#issuecomment-4311888388
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 513011`
Commit: `067b1c8e5c3310a77e0a38a2e60d5e9b3cb9ecd5`

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python314Packages.pyannote-audio
- python314Packages.pyannote-audio.dist
- python314Packages.whisperx
- python314Packages.whisperx.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

  :white_check_mark: 93 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- beets (python313Packages.beets)
- beets.dist (python313Packages.beets.dist)
- calibre
- convertx
- exo
- exo.dist
- frigate
- music-assistant
- music-assistant.dist
- open-webui
- open-webui.dist
- pianotrans
- pianotrans.dist
- piper-tts
- piper-tts.dist
- pitivi
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python313Packages.clu
- python313Packages.clu.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.librosa
- python313Packages.librosa.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.llm-sentence-transformers
- python313Packages.llm-sentence-transformers.dist
- python313Packages.manifest-ml
- python313Packages.manifest-ml.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.piano-transcription-inference
- python313Packages.piano-transcription-inference.dist
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.torch-audiomentations
- python313Packages.torch-audiomentations.dist
- python313Packages.torchcrepe
- python313Packages.torchcrepe.dist
- python313Packages.torchlibrosa
- python313Packages.torchlibrosa.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python314Packages.beetcamp
- python314Packages.beetcamp.dist
- python314Packages.beets
- python314Packages.beets.dist
- python314Packages.langchain-huggingface
- python314Packages.langchain-huggingface.dist
- python314Packages.librosa
- python314Packages.librosa.dist
- python314Packages.llm-sentence-transformers
- python314Packages.llm-sentence-transformers.dist
- python314Packages.manifest-ml
- python314Packages.manifest-ml.dist
- python314Packages.mlcroissant
- python314Packages.mlcroissant.dist
- python314Packages.piano-transcription-inference
- python314Packages.piano-transcription-inference.dist
- python314Packages.sentence-transformers
- python314Packages.sentence-transformers.dist
- python314Packages.tinygrad
- python314Packages.tinygrad.dist
- python314Packages.torch-audiomentations
- python314Packages.torch-audiomentations.dist
- python314Packages.torchcrepe
- python314Packages.torchcrepe.dist
- python314Packages.torchlibrosa
- python314Packages.torchlibrosa.dist
- python314Packages.txtai
- python314Packages.txtai.dist
- redlist
- redlist.dist
- supergee
- tts
- tts.dist
- unbook
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim
- wyoming-piper
- wyoming-piper.dist

---
### `aarch64-linux`

  :x: 10 packages failed to build:

- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python314Packages.pyannote-audio
- python314Packages.pyannote-audio.dist
- python314Packages.whisperx
- python314Packages.whisperx.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

  :white_check_mark: 82 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- beets (python313Packages.beets)
- beets.dist (python313Packages.beets.dist)
- calibre
- convertx
- exo
- exo.dist
- frigate
- music-assistant
- music-assistant.dist
- open-webui
- open-webui.dist
- pianotrans
- pianotrans.dist
- piper-tts
- piper-tts.dist
- pitivi
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.librosa
- python313Packages.librosa.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.llm-sentence-transformers
- python313Packages.llm-sentence-transformers.dist
- python313Packages.manifest-ml
- python313Packages.manifest-ml.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.piano-transcription-inference
- python313Packages.piano-transcription-inference.dist
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.torch-audiomentations
- python313Packages.torch-audiomentations.dist
- python313Packages.torchcrepe
- python313Packages.torchcrepe.dist
- python313Packages.torchlibrosa
- python313Packages.torchlibrosa.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python314Packages.beetcamp
- python314Packages.beetcamp.dist
- python314Packages.beets
- python314Packages.beets.dist
- python314Packages.langchain-huggingface
- python314Packages.langchain-huggingface.dist
- python314Packages.librosa
- python314Packages.librosa.dist
- python314Packages.llm-sentence-transformers
- python314Packages.llm-sentence-transformers.dist
- python314Packages.manifest-ml
- python314Packages.manifest-ml.dist
- python314Packages.mlcroissant
- python314Packages.mlcroissant.dist
- python314Packages.piano-transcription-inference
- python314Packages.piano-transcription-inference.dist
- python314Packages.sentence-transformers
- python314Packages.sentence-transformers.dist
- python314Packages.tinygrad
- python314Packages.tinygrad.dist
- python314Packages.torch-audiomentations
- python314Packages.torch-audiomentations.dist
- python314Packages.torchcrepe
- python314Packages.torchcrepe.dist
- python314Packages.torchlibrosa
- python314Packages.torchlibrosa.dist
- python314Packages.txtai
- python314Packages.txtai.dist
- redlist
- redlist.dist
- supergee
- unbook
- wyoming-piper
- wyoming-piper.dist

---
### `x86_64-darwin`

  :x: 12 packages failed to build:

- beets (python313Packages.beets)
- beets.dist (python313Packages.beets.dist)
- music-assistant
- music-assistant.dist
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python314Packages.beetcamp
- python314Packages.beetcamp.dist
- python314Packages.beets
- python314Packages.beets.dist
- redlist
- redlist.dist

  :white_check_mark: 22 packages built:

- pianotrans
- pianotrans.dist
- python313Packages.librosa
- python313Packages.librosa.dist
- python313Packages.piano-transcription-inference
- python313Packages.piano-transcription-inference.dist
- python313Packages.torch-audiomentations
- python313Packages.torch-audiomentations.dist
- python313Packages.torchcrepe
- python313Packages.torchcrepe.dist
- python313Packages.torchlibrosa
- python313Packages.torchlibrosa.dist
- python314Packages.librosa
- python314Packages.librosa.dist
- python314Packages.piano-transcription-inference
- python314Packages.piano-transcription-inference.dist
- python314Packages.torch-audiomentations
- python314Packages.torch-audiomentations.dist
- python314Packages.torchcrepe
- python314Packages.torchcrepe.dist
- python314Packages.torchlibrosa
- python314Packages.torchlibrosa.dist

---
### `aarch64-darwin`

  :x: 22 packages failed to build:

- beets (python313Packages.beets)
- beets.dist (python313Packages.beets.dist)
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python314Packages.beetcamp
- python314Packages.beetcamp.dist
- python314Packages.beets
- python314Packages.beets.dist
- python314Packages.pyannote-audio
- python314Packages.pyannote-audio.dist
- python314Packages.whisperx
- python314Packages.whisperx.dist
- redlist
- redlist.dist
- tts
- tts.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

  :white_check_mark: 32 packages built:

- exo
- exo.dist
- pianotrans
- pianotrans.dist
- python313Packages.librosa
- python313Packages.librosa.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.piano-transcription-inference
- python313Packages.piano-transcription-inference.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.torch-audiomentations
- python313Packages.torch-audiomentations.dist
- python313Packages.torchcrepe
- python313Packages.torchcrepe.dist
- python313Packages.torchlibrosa
- python313Packages.torchlibrosa.dist
- python314Packages.librosa
- python314Packages.librosa.dist
- python314Packages.mlcroissant
- python314Packages.mlcroissant.dist
- python314Packages.piano-transcription-inference
- python314Packages.piano-transcription-inference.dist
- python314Packages.tinygrad
- python314Packages.tinygrad.dist
- python314Packages.torch-audiomentations
- python314Packages.torch-audiomentations.dist
- python314Packages.torchcrepe
- python314Packages.torchcrepe.dist
- python314Packages.torchlibrosa
- python314Packages.torchlibrosa.dist
