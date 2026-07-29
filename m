From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydub: don't warn on calls to ffmpeg
Date: Wed, 29 Jul 2026 14:54:58 +0000
Message-ID: <546854.c5119488829@nixpkgs.nixlore.dev>
In-Reply-To: <546854@nixpkgs.nixlore.dev>
References: <546854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546854#issuecomment-5119488829
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 546854`
Commit: [`0e691ca3e8f4e645f435f7ad3ad22cf58da3c5da`](https://github.com/NixOS/nixpkgs/commit/0e691ca3e8f4e645f435f7ad3ad22cf58da3c5da) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0e691ca3e8f4e645f435f7ad3ad22cf58da3c5da..pull/546854/head))
Merge: [`9c62e9dcf63f0f37e3a2d2662451ea92efed73c8`](https://github.com/NixOS/nixpkgs/commit/9c62e9dcf63f0f37e3a2d2662451ea92efed73c8)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/30460851733/attempts/1

---
### `x86_64-linux`

  :x: 20 packages failed to build:

- lacus
- manim-slides
- python313Packages.clu
- python313Packages.dm-sonnet
- python313Packages.gradio
- python313Packages.gradio-client
- python313Packages.gradio-pdf
- python313Packages.hf-gradio
- python313Packages.lacuscore
- python313Packages.smolagents
- python313Packages.tensorflow-datasets
- python313Packages.txtai
- python314Packages.gradio
- python314Packages.gradio-client
- python314Packages.gradio-pdf
- python314Packages.hf-gradio
- python314Packages.lacuscore
- python314Packages.smolagents
- python314Packages.txtai
- rembg

  :white_check_mark: 38 packages built:

- adscan
- aider-chat
- aider-chat-full
- aider-chat-with-bedrock
- aider-chat-with-browser
- aider-chat-with-help
- aider-chat-with-playwright
- alpaca
- convertx
- ffsubsync
- git-sim
- gruut
- manim
- markitdown
- markitdown-mcp
- mpvScripts.autosubsync-mpv
- newelle
- open-webui
- python313Packages.aigpy
- python313Packages.auditok
- python313Packages.gruut
- python313Packages.manim
- python313Packages.manimgl
- python313Packages.markitdown
- python313Packages.pydub
- python313Packages.pypasser
- python313Packages.tami4edgeapi
- python314Packages.aigpy
- python314Packages.auditok
- python314Packages.gruut
- python314Packages.manim
- python314Packages.manimgl
- python314Packages.markitdown
- python314Packages.pydub
- python314Packages.pypasser
- python314Packages.tami4edgeapi
- tests.home-assistant-components.tami4
- tidal-dl

---
### `aarch64-linux`

  :x: 18 packages failed to build:

- adscan
- lacus
- manim-slides
- python313Packages.gradio
- python313Packages.gradio-client
- python313Packages.gradio-pdf
- python313Packages.hf-gradio
- python313Packages.lacuscore
- python313Packages.smolagents
- python313Packages.txtai
- python314Packages.gradio
- python314Packages.gradio-client
- python314Packages.gradio-pdf
- python314Packages.hf-gradio
- python314Packages.lacuscore
- python314Packages.smolagents
- python314Packages.txtai
- rembg

  :white_check_mark: 37 packages built:

- aider-chat
- aider-chat-full
- aider-chat-with-bedrock
- aider-chat-with-browser
- aider-chat-with-help
- aider-chat-with-playwright
- alpaca
- convertx
- ffsubsync
- git-sim
- gruut
- manim
- markitdown
- markitdown-mcp
- mpvScripts.autosubsync-mpv
- newelle
- open-webui
- python313Packages.aigpy
- python313Packages.auditok
- python313Packages.gruut
- python313Packages.manim
- python313Packages.manimgl
- python313Packages.markitdown
- python313Packages.pydub
- python313Packages.pypasser
- python313Packages.tami4edgeapi
- python314Packages.aigpy
- python314Packages.auditok
- python314Packages.gruut
- python314Packages.manim
- python314Packages.manimgl
- python314Packages.markitdown
- python314Packages.pydub
- python314Packages.pypasser
- python314Packages.tami4edgeapi
- tests.home-assistant-components.tami4
- tidal-dl

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 16 packages failed to build:

- git-sim
- lacus
- manim-slides
- python313Packages.gradio
- python313Packages.gradio-client
- python313Packages.gradio-pdf
- python313Packages.hf-gradio
- python313Packages.lacuscore
- python313Packages.smolagents
- python314Packages.gradio
- python314Packages.gradio-client
- python314Packages.gradio-pdf
- python314Packages.hf-gradio
- python314Packages.lacuscore
- python314Packages.smolagents
- rembg

  :white_check_mark: 29 packages built:

- aider-chat
- aider-chat-with-bedrock
- aider-chat-with-browser
- aider-chat-with-playwright
- ffsubsync
- gruut
- manim
- markitdown
- markitdown-mcp
- mpvScripts.autosubsync-mpv
- python313Packages.aigpy
- python313Packages.auditok
- python313Packages.gruut
- python313Packages.manim
- python313Packages.manimgl
- python313Packages.markitdown
- python313Packages.pydub
- python313Packages.pypasser
- python313Packages.tami4edgeapi
- python314Packages.aigpy
- python314Packages.auditok
- python314Packages.gruut
- python314Packages.manim
- python314Packages.manimgl
- python314Packages.markitdown
- python314Packages.pydub
- python314Packages.pypasser
- python314Packages.tami4edgeapi
- tidal-dl
