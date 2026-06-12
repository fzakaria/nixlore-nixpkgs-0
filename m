From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch-lightning: 2.6.4 -> 2.6.5
Date: Fri, 12 Jun 2026 08:40:04 +0000
Message-ID: <525131.c4689205822@nixpkgs.nixlore.dev>
In-Reply-To: <525131@nixpkgs.nixlore.dev>
References: <525131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525131#issuecomment-4689205822
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 525131`
Commit: `22182e936fb585febe84817bfb1736a3aac3376d`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- python313Packages.kserve
- python313Packages.torchrl
- python313Packages.vllm
- vllm

  :white_check_mark: 52 packages built:

- aider-chat-full
- aider-chat-with-help
- calibre
- convertx
- open-webui
- piper-tts
- python313Packages.daft
- python313Packages.encodec
- python313Packages.executorch
- python313Packages.fastmri
- python313Packages.finetuning-scheduler
- python313Packages.gluonts
- python313Packages.langchain-huggingface
- python313Packages.lightning
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llm-sentence-transformers
- python313Packages.manifest-ml
- python313Packages.pyannote-audio
- python313Packages.pytorch-lightning
- python313Packages.sentence-transformers
- python313Packages.speechbrain
- python313Packages.torch-audiomentations
- python313Packages.torch-pitch-shift
- python313Packages.torchaudio
- python313Packages.torchcrepe
- python313Packages.torchmd-net
- python313Packages.txtai
- whisperx (python313Packages.whisperx)
- python314Packages.encodec
- python314Packages.fastmri
- python314Packages.finetuning-scheduler
- python314Packages.langchain-huggingface
- python314Packages.lightning
- python314Packages.llm-sentence-transformers
- python314Packages.manifest-ml
- python314Packages.pyannote-audio
- python314Packages.pytorch-lightning
- python314Packages.sentence-transformers
- python314Packages.speechbrain
- python314Packages.torch-audiomentations
- python314Packages.torch-pitch-shift
- python314Packages.torchaudio
- python314Packages.torchcrepe
- python314Packages.torchmd-net
- python314Packages.txtai
- python314Packages.whisperx
- tts
- unbook
- vectorcode
- vimPlugins.vectorcode-nvim
- whisper-ctranslate2
- wyoming-piper

---
### `aarch64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- python313Packages.torchrl
- python313Packages.vllm
- vllm

  :white_check_mark: 48 packages built:

- aider-chat-full
- aider-chat-with-help
- calibre
- convertx
- open-webui
- piper-tts
- python313Packages.daft
- python313Packages.encodec
- python313Packages.fastmri
- python313Packages.finetuning-scheduler
- python313Packages.gluonts
- python313Packages.langchain-huggingface
- python313Packages.lightning
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llm-sentence-transformers
- python313Packages.manifest-ml
- python313Packages.pyannote-audio
- python313Packages.pytorch-lightning
- python313Packages.sentence-transformers
- python313Packages.speechbrain
- python313Packages.torch-audiomentations
- python313Packages.torch-pitch-shift
- python313Packages.torchaudio
- python313Packages.torchcrepe
- python313Packages.torchmd-net
- python313Packages.txtai
- whisperx (python313Packages.whisperx)
- python314Packages.encodec
- python314Packages.fastmri
- python314Packages.finetuning-scheduler
- python314Packages.langchain-huggingface
- python314Packages.lightning
- python314Packages.llm-sentence-transformers
- python314Packages.manifest-ml
- python314Packages.pyannote-audio
- python314Packages.pytorch-lightning
- python314Packages.sentence-transformers
- python314Packages.speechbrain
- python314Packages.torch-audiomentations
- python314Packages.torch-pitch-shift
- python314Packages.torchaudio
- python314Packages.torchcrepe
- python314Packages.torchmd-net
- python314Packages.txtai
- python314Packages.whisperx
- unbook
- whisper-ctranslate2
- wyoming-piper

---
### `x86_64-darwin`

  :white_check_mark: 18 packages built:

- python313Packages.encodec
- python313Packages.finetuning-scheduler
- python313Packages.lightning
- python313Packages.pytorch-lightning
- python313Packages.speechbrain
- python313Packages.torch-audiomentations
- python313Packages.torch-pitch-shift
- python313Packages.torchaudio
- python313Packages.torchcrepe
- python314Packages.encodec
- python314Packages.finetuning-scheduler
- python314Packages.lightning
- python314Packages.pytorch-lightning
- python314Packages.speechbrain
- python314Packages.torch-audiomentations
- python314Packages.torch-pitch-shift
- python314Packages.torchaudio
- python314Packages.torchcrepe

---
### `aarch64-darwin`

  :white_check_mark: 29 packages built:

- python313Packages.encodec
- python313Packages.fastmri
- python313Packages.finetuning-scheduler
- python313Packages.gluonts
- python313Packages.lightning
- python313Packages.pyannote-audio
- python313Packages.pytorch-lightning
- python313Packages.speechbrain
- python313Packages.torch-audiomentations
- python313Packages.torch-pitch-shift
- python313Packages.torchaudio
- python313Packages.torchcrepe
- python313Packages.torchmd-net
- whisperx (python313Packages.whisperx)
- python314Packages.encodec
- python314Packages.fastmri
- python314Packages.finetuning-scheduler
- python314Packages.lightning
- python314Packages.pyannote-audio
- python314Packages.pytorch-lightning
- python314Packages.speechbrain
- python314Packages.torch-audiomentations
- python314Packages.torch-pitch-shift
- python314Packages.torchaudio
- python314Packages.torchcrepe
- python314Packages.torchmd-net
- python314Packages.whisperx
- tts
- whisper-ctranslate2
