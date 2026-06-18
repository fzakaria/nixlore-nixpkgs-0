From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wurlitzer: migrate to pyproject
Date: Thu, 18 Jun 2026 18:08:10 +0000
Message-ID: <532998.c4744821003@nixpkgs.nixlore.dev>
In-Reply-To: <532998@nixpkgs.nixlore.dev>
References: <532998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532998#issuecomment-4744821003
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 532998`
Commit: [`1984172c30268186f92180aba85f7ac3e95e2ab7`](https://github.com/NixOS/nixpkgs/commit/1984172c30268186f92180aba85f7ac3e95e2ab7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1984172c30268186f92180aba85f7ac3e95e2ab7..pull/532998/head))
Merge: [`22eed688ad948eb9e8a1c393fe5def0ec1871699`](https://github.com/NixOS/nixpkgs/commit/22eed688ad948eb9e8a1c393fe5def0ec1871699)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/27767121053

---
### `x86_64-linux`

  :x: 1 package failed to build:

- frigate

  :white_check_mark: 92 packages built:

- adscan
- adscan.dist
- alpaca
- convertx
- hns
- hns.dist
- lacus
- lacus.dist
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- markitdown-mcp
- markitdown-mcp.dist
- newelle
- open-webui
- open-webui.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.argostranslate
- python313Packages.argostranslate.dist
- python313Packages.comet-ml
- python313Packages.comet-ml.dist
- python313Packages.cometx
- python313Packages.cometx.dist
- python313Packages.ctranslate2
- python313Packages.ctranslate2.dist
- python313Packages.energyflow
- python313Packages.energyflow.dist
- python313Packages.executorch
- python313Packages.executorch.dist
- python313Packages.faster-whisper
- python313Packages.faster-whisper.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist
- python313Packages.osxphotos
- python313Packages.osxphotos.dist
- python313Packages.pypasser
- python313Packages.pypasser.dist
- python313Packages.speechrecognition
- python313Packages.speechrecognition.dist
- spyder (python313Packages.spyder)
- python313Packages.spyder-kernels
- python313Packages.spyder-kernels.dist
- spyder.dist (python313Packages.spyder.dist)
- python313Packages.tami4edgeapi
- python313Packages.tami4edgeapi.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python313Packages.translatehtml
- python313Packages.translatehtml.dist
- python313Packages.wasserstein
- python313Packages.wasserstein.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python313Packages.wurlitzer
- python313Packages.wurlitzer.dist
- python314Packages.comet-ml
- python314Packages.comet-ml.dist
- python314Packages.cometx
- python314Packages.cometx.dist
- python314Packages.ctranslate2
- python314Packages.ctranslate2.dist
- python314Packages.faster-whisper
- python314Packages.faster-whisper.dist
- python314Packages.lacuscore
- python314Packages.lacuscore.dist
- python314Packages.markitdown
- python314Packages.markitdown.dist
- python314Packages.osxphotos
- python314Packages.osxphotos.dist
- python314Packages.pypasser
- python314Packages.pypasser.dist
- python314Packages.speechrecognition
- python314Packages.speechrecognition.dist
- python314Packages.spyder
- python314Packages.spyder-kernels
- python314Packages.spyder-kernels.dist
- python314Packages.spyder.dist
- python314Packages.tami4edgeapi
- python314Packages.tami4edgeapi.dist
- python314Packages.wasserstein
- python314Packages.wasserstein.dist
- python314Packages.whisperx
- python314Packages.whisperx.dist
- python314Packages.wurlitzer
- python314Packages.wurlitzer.dist
- tests.home-assistant-components.tami4
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wyoming-faster-whisper
- wyoming-faster-whisper.dist

---
### `aarch64-linux`

  :x: 51 packages failed to build:

- adscan
- adscan.dist
- alpaca
- convertx
- frigate
- hns
- hns.dist
- lacus
- lacus.dist
- markitdown-mcp
- markitdown-mcp.dist
- newelle
- open-webui
- open-webui.dist
- python313Packages.faster-whisper
- python313Packages.faster-whisper.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist
- python313Packages.pypasser
- python313Packages.pypasser.dist
- python313Packages.speechrecognition
- python313Packages.speechrecognition.dist
- spyder (python313Packages.spyder)
- spyder.dist (python313Packages.spyder.dist)
- python313Packages.tami4edgeapi
- python313Packages.tami4edgeapi.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python314Packages.faster-whisper
- python314Packages.faster-whisper.dist
- python314Packages.lacuscore
- python314Packages.lacuscore.dist
- python314Packages.markitdown
- python314Packages.markitdown.dist
- python314Packages.pypasser
- python314Packages.pypasser.dist
- python314Packages.speechrecognition
- python314Packages.speechrecognition.dist
- python314Packages.spyder
- python314Packages.spyder.dist
- python314Packages.tami4edgeapi
- python314Packages.tami4edgeapi.dist
- python314Packages.whisperx
- python314Packages.whisperx.dist
- tests.home-assistant-components.tami4
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wyoming-faster-whisper
- wyoming-faster-whisper.dist

  :white_check_mark: 38 packages built:

- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.argostranslate
- python313Packages.argostranslate.dist
- python313Packages.comet-ml
- python313Packages.comet-ml.dist
- python313Packages.cometx
- python313Packages.cometx.dist
- python313Packages.ctranslate2
- python313Packages.ctranslate2.dist
- python313Packages.energyflow
- python313Packages.energyflow.dist
- python313Packages.osxphotos
- python313Packages.osxphotos.dist
- python313Packages.spyder-kernels
- python313Packages.spyder-kernels.dist
- python313Packages.translatehtml
- python313Packages.translatehtml.dist
- python313Packages.wasserstein
- python313Packages.wasserstein.dist
- python313Packages.wurlitzer
- python313Packages.wurlitzer.dist
- python314Packages.comet-ml
- python314Packages.comet-ml.dist
- python314Packages.cometx
- python314Packages.cometx.dist
- python314Packages.ctranslate2
- python314Packages.ctranslate2.dist
- python314Packages.osxphotos
- python314Packages.osxphotos.dist
- python314Packages.spyder-kernels
- python314Packages.spyder-kernels.dist
- python314Packages.wasserstein
- python314Packages.wasserstein.dist
- python314Packages.wurlitzer
- python314Packages.wurlitzer.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 12 packages built:

- python313Packages.comet-ml
- python313Packages.comet-ml.dist
- python313Packages.wasserstein
- python313Packages.wasserstein.dist
- python313Packages.wurlitzer
- python313Packages.wurlitzer.dist
- python314Packages.comet-ml
- python314Packages.comet-ml.dist
- python314Packages.wasserstein
- python314Packages.wasserstein.dist
- python314Packages.wurlitzer
- python314Packages.wurlitzer.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 74 packages built:

- hns
- hns.dist
- lacus
- lacus.dist
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- markitdown-mcp
- markitdown-mcp.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.argostranslate
- python313Packages.argostranslate.dist
- python313Packages.comet-ml
- python313Packages.comet-ml.dist
- python313Packages.cometx
- python313Packages.cometx.dist
- python313Packages.ctranslate2
- python313Packages.ctranslate2.dist
- python313Packages.energyflow
- python313Packages.energyflow.dist
- python313Packages.faster-whisper
- python313Packages.faster-whisper.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist
- python313Packages.pypasser
- python313Packages.pypasser.dist
- python313Packages.speechrecognition
- python313Packages.speechrecognition.dist
- python313Packages.spyder-kernels
- python313Packages.spyder-kernels.dist
- python313Packages.tami4edgeapi
- python313Packages.tami4edgeapi.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python313Packages.translatehtml
- python313Packages.translatehtml.dist
- python313Packages.wasserstein
- python313Packages.wasserstein.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python313Packages.wurlitzer
- python313Packages.wurlitzer.dist
- python314Packages.comet-ml
- python314Packages.comet-ml.dist
- python314Packages.cometx
- python314Packages.cometx.dist
- python314Packages.ctranslate2
- python314Packages.ctranslate2.dist
- python314Packages.faster-whisper
- python314Packages.faster-whisper.dist
- python314Packages.lacuscore
- python314Packages.lacuscore.dist
- python314Packages.markitdown
- python314Packages.markitdown.dist
- python314Packages.pypasser
- python314Packages.pypasser.dist
- python314Packages.speechrecognition
- python314Packages.speechrecognition.dist
- python314Packages.spyder-kernels
- python314Packages.spyder-kernels.dist
- python314Packages.tami4edgeapi
- python314Packages.tami4edgeapi.dist
- python314Packages.wasserstein
- python314Packages.wasserstein.dist
- python314Packages.whisperx
- python314Packages.whisperx.dist
- python314Packages.wurlitzer
- python314Packages.wurlitzer.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wyoming-faster-whisper
- wyoming-faster-whisper.dist
