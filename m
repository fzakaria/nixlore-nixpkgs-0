From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiohttp-socks: 0.11.0 -> 0.12.0
Date: Mon, 17 Aug 2026 14:35:59 +0000
Message-ID: <552524.c5317096151@nixpkgs.nixlore.dev>
In-Reply-To: <552524@nixpkgs.nixlore.dev>
References: <552524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552524#issuecomment-5317096151
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 552524`
Commit: [`b3396e74833af485adc75ccd174277fa1cb04557`](https://github.com/NixOS/nixpkgs/commit/b3396e74833af485adc75ccd174277fa1cb04557) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b3396e74833af485adc75ccd174277fa1cb04557..pull/552524/head))
Merge: [`29f16c7638a9bfcc9ddc52afe84f12fa4dee6f5e`](https://github.com/NixOS/nixpkgs/commit/29f16c7638a9bfcc9ddc52afe84f12fa4dee6f5e)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/32031490438/attempts/1

---
### `x86_64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- electrum-grs
- electrum-ltc
- matrix-commander
- pantalaimon
- pantalaimon-headless

  :x: 2 packages failed to build:

- matrix-zulip-bridge
- zulip-term

  :white_check_mark: 61 packages built:

- aider-chat-full
- aider-chat-with-help
- alpaca
- blockstream-electrs
- electrum
- flexget
- lacus
- maigret
- music-assistant
- open-webui
- paperless-ngx
- phonemizer
- python313Packages.aiogram
- python313Packages.aiohttp-socks
- python313Packages.csvw
- python313Packages.daft
- python313Packages.electrum-aionostr
- python313Packages.frictionless
- python313Packages.kokoro
- python313Packages.lacuscore
- python313Packages.langchain-huggingface
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llm-sentence-transformers
- python313Packages.manifest-ml
- python313Packages.matrix-nio
- python313Packages.misaki
- python313Packages.pandera
- python313Packages.phonemizer
- python313Packages.playwrightcapture
- python313Packages.segments
- python313Packages.sentence-transformers
- python313Packages.svgdigitizer
- python313Packages.txtai
- python313Packages.zulip
- python314Packages.aiogram
- python314Packages.aiohttp-socks
- python314Packages.csvw
- python314Packages.daft
- python314Packages.electrum-aionostr
- python314Packages.frictionless
- python314Packages.kokoro
- python314Packages.lacuscore
- python314Packages.langchain-huggingface
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llm-sentence-transformers
- python314Packages.manifest-ml
- python314Packages.matrix-nio
- python314Packages.misaki
- python314Packages.pandera
- python314Packages.phonemizer
- python314Packages.playwrightcapture
- python314Packages.segments
- python314Packages.sentence-transformers
- python314Packages.svgdigitizer
- python314Packages.txtai
- python314Packages.zulip
- tests.home-assistant-components.matrix
- theharvester
- vectorcode
- vimPlugins.vectorcode-nvim
- visidata

---
### `aarch64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- electrum-grs
- electrum-ltc
- matrix-commander
- pantalaimon
- pantalaimon-headless

  :x: 3 packages failed to build:

- matrix-zulip-bridge
- music-assistant
- zulip-term

  :white_check_mark: 57 packages built:

- aider-chat-full
- aider-chat-with-help
- alpaca
- electrum
- flexget
- lacus
- maigret
- open-webui
- paperless-ngx
- phonemizer
- python313Packages.aiogram
- python313Packages.aiohttp-socks
- python313Packages.csvw
- python313Packages.daft
- python313Packages.electrum-aionostr
- python313Packages.frictionless
- python313Packages.kokoro
- python313Packages.lacuscore
- python313Packages.langchain-huggingface
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llm-sentence-transformers
- python313Packages.manifest-ml
- python313Packages.matrix-nio
- python313Packages.misaki
- python313Packages.pandera
- python313Packages.phonemizer
- python313Packages.playwrightcapture
- python313Packages.segments
- python313Packages.sentence-transformers
- python313Packages.svgdigitizer
- python313Packages.txtai
- python313Packages.zulip
- python314Packages.aiogram
- python314Packages.aiohttp-socks
- python314Packages.csvw
- python314Packages.daft
- python314Packages.electrum-aionostr
- python314Packages.frictionless
- python314Packages.kokoro
- python314Packages.lacuscore
- python314Packages.langchain-huggingface
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llm-sentence-transformers
- python314Packages.manifest-ml
- python314Packages.matrix-nio
- python314Packages.misaki
- python314Packages.pandera
- python314Packages.phonemizer
- python314Packages.playwrightcapture
- python314Packages.segments
- python314Packages.sentence-transformers
- python314Packages.svgdigitizer
- python314Packages.txtai
- python314Packages.zulip
- tests.home-assistant-components.matrix
- theharvester
- visidata

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 5 packages marked as broken and skipped:

- electrum-grs
- electrum-ltc
- matrix-commander
- pantalaimon
- pantalaimon-headless

  :x: 9 packages failed to build:

- aider-chat-full
- electrum
- flexget
- matrix-zulip-bridge
- open-webui
- python313Packages.daft
- python314Packages.daft
- python314Packages.llm-sentence-transformers
- zulip-term

  :white_check_mark: 47 packages built:

- aider-chat-with-help
- lacus
- paperless-ngx
- phonemizer
- python313Packages.aiogram
- python313Packages.aiohttp-socks
- python313Packages.csvw
- python313Packages.electrum-aionostr
- python313Packages.frictionless
- python313Packages.kokoro
- python313Packages.lacuscore
- python313Packages.langchain-huggingface
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llm-sentence-transformers
- python313Packages.manifest-ml
- python313Packages.matrix-nio
- python313Packages.misaki
- python313Packages.pandera
- python313Packages.phonemizer
- python313Packages.playwrightcapture
- python313Packages.segments
- python313Packages.sentence-transformers
- python313Packages.svgdigitizer
- python313Packages.zulip
- python314Packages.aiogram
- python314Packages.aiohttp-socks
- python314Packages.csvw
- python314Packages.electrum-aionostr
- python314Packages.frictionless
- python314Packages.kokoro
- python314Packages.lacuscore
- python314Packages.langchain-huggingface
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.manifest-ml
- python314Packages.matrix-nio
- python314Packages.misaki
- python314Packages.pandera
- python314Packages.phonemizer
- python314Packages.playwrightcapture
- python314Packages.segments
- python314Packages.sentence-transformers
- python314Packages.svgdigitizer
- python314Packages.zulip
- theharvester
- vectorcode
- vimPlugins.vectorcode-nvim
- visidata
