From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.speechbrain: fix build with torchaudio 2.9
Date: Fri, 31 Oct 2025 23:15:44 +0000
Message-ID: <457376.c3475189881@nixpkgs.nixlore.dev>
In-Reply-To: <457376@nixpkgs.nixlore.dev>
References: <457376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457376#issuecomment-3475189881
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 457376`
Commit: `9f261152547f62e5cac695eb85cc85bb99b69206`

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.whisperx
- python312Packages.whisperx.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- whisper-ctranslate2
- whisper-ctranslate2.dist

  :white_check_mark: 4 packages built:

- python312Packages.speechbrain
- python312Packages.speechbrain.dist
- python313Packages.speechbrain
- python313Packages.speechbrain.dist

---
### `aarch64-linux`

  :x: 10 packages failed to build:

- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.whisperx
- python312Packages.whisperx.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- whisper-ctranslate2
- whisper-ctranslate2.dist

  :white_check_mark: 4 packages built:

- python312Packages.speechbrain
- python312Packages.speechbrain.dist
- python313Packages.speechbrain
- python313Packages.speechbrain.dist

---
### `x86_64-darwin`

  :x: 10 packages failed to build:

- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.whisperx
- python312Packages.whisperx.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- whisper-ctranslate2
- whisper-ctranslate2.dist

  :white_check_mark: 4 packages built:

- python312Packages.speechbrain
- python312Packages.speechbrain.dist
- python313Packages.speechbrain
- python313Packages.speechbrain.dist

---
### `aarch64-darwin`

  :x: 10 packages failed to build:

- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.whisperx
- python312Packages.whisperx.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- whisper-ctranslate2
- whisper-ctranslate2.dist

  :white_check_mark: 4 packages built:

- python312Packages.speechbrain
- python312Packages.speechbrain.dist
- python313Packages.speechbrain
- python313Packages.speechbrain.dist
