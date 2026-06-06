From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.betamax-serializers: migrate to pyproject
Date: Sat, 06 Jun 2026 10:25:09 +0000
Message-ID: <528733.c4638242199@nixpkgs.nixlore.dev>
In-Reply-To: <528733@nixpkgs.nixlore.dev>
References: <528733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528733#issuecomment-4638242199
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528733`
Commit: [`f2ea04cffb4ef561edc847576421597396cc3798`](https://github.com/NixOS/nixpkgs/commit/f2ea04cffb4ef561edc847576421597396cc3798) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f2ea04cffb4ef561edc847576421597396cc3798..pull/528733/head))
Merge: [`67a6d67ed564143e0c2755354c11c2d471669bd8`](https://github.com/NixOS/nixpkgs/commit/67a6d67ed564143e0c2755354c11c2d471669bd8)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/27058688892

---
### `x86_64-linux`

  :white_check_mark: 88 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- alpaca
- giara
- open-webui
- open-webui.dist
- phonemizer (python313Packages.phonemizer)
- phonemizer.dist (python313Packages.phonemizer.dist)
- py-wacz (python313Packages.wacz)
- py-wacz.dist (python313Packages.wacz.dist)
- python313Packages.betamax-serializers
- python313Packages.betamax-serializers.dist
- python313Packages.csvw
- python313Packages.csvw.dist
- python313Packages.daft
- python313Packages.daft.dist
- python313Packages.frictionless
- python313Packages.frictionless.dist
- python313Packages.kokoro
- python313Packages.kokoro.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.llm-sentence-transformers
- python313Packages.llm-sentence-transformers.dist
- python313Packages.manifest-ml
- python313Packages.manifest-ml.dist
- python313Packages.misaki
- python313Packages.misaki.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.praw
- python313Packages.praw.dist
- python313Packages.prawcore
- python313Packages.prawcore.dist
- python313Packages.segments
- python313Packages.segments.dist
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- python313Packages.sopel
- python313Packages.sopel.dist
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python314Packages.betamax-serializers
- python314Packages.betamax-serializers.dist
- python314Packages.csvw
- python314Packages.csvw.dist
- python314Packages.frictionless
- python314Packages.frictionless.dist
- python314Packages.langchain-huggingface
- python314Packages.langchain-huggingface.dist
- python314Packages.llm-sentence-transformers
- python314Packages.llm-sentence-transformers.dist
- python314Packages.manifest-ml
- python314Packages.manifest-ml.dist
- python314Packages.misaki
- python314Packages.misaki.dist
- python314Packages.pandera
- python314Packages.pandera.dist
- python314Packages.phonemizer
- python314Packages.phonemizer.dist
- python314Packages.praw
- python314Packages.praw.dist
- python314Packages.prawcore
- python314Packages.prawcore.dist
- python314Packages.segments
- python314Packages.segments.dist
- python314Packages.sentence-transformers
- python314Packages.sentence-transformers.dist
- python314Packages.sopel
- python314Packages.sopel.dist
- python314Packages.svgdigitizer
- python314Packages.svgdigitizer.dist
- python314Packages.txtai
- python314Packages.txtai.dist
- python314Packages.wacz
- python314Packages.wacz.dist
- tests.home-assistant-components.reddit
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim
- visidata
- visidata.dist

---
### `aarch64-linux`

  :x: 10 packages failed to build:

- python314Packages.langchain-huggingface
- python314Packages.langchain-huggingface.dist
- python314Packages.llm-sentence-transformers
- python314Packages.llm-sentence-transformers.dist
- python314Packages.manifest-ml
- python314Packages.manifest-ml.dist
- python314Packages.sentence-transformers
- python314Packages.sentence-transformers.dist
- python314Packages.txtai
- python314Packages.txtai.dist

  :white_check_mark: 75 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- alpaca
- giara
- open-webui
- open-webui.dist
- phonemizer (python313Packages.phonemizer)
- phonemizer.dist (python313Packages.phonemizer.dist)
- py-wacz (python313Packages.wacz)
- py-wacz.dist (python313Packages.wacz.dist)
- python313Packages.betamax-serializers
- python313Packages.betamax-serializers.dist
- python313Packages.csvw
- python313Packages.csvw.dist
- python313Packages.daft
- python313Packages.daft.dist
- python313Packages.frictionless
- python313Packages.frictionless.dist
- python313Packages.kokoro
- python313Packages.kokoro.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.llm-sentence-transformers
- python313Packages.llm-sentence-transformers.dist
- python313Packages.manifest-ml
- python313Packages.manifest-ml.dist
- python313Packages.misaki
- python313Packages.misaki.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.praw
- python313Packages.praw.dist
- python313Packages.prawcore
- python313Packages.prawcore.dist
- python313Packages.segments
- python313Packages.segments.dist
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- python313Packages.sopel
- python313Packages.sopel.dist
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python314Packages.betamax-serializers
- python314Packages.betamax-serializers.dist
- python314Packages.csvw
- python314Packages.csvw.dist
- python314Packages.frictionless
- python314Packages.frictionless.dist
- python314Packages.misaki
- python314Packages.misaki.dist
- python314Packages.pandera
- python314Packages.pandera.dist
- python314Packages.phonemizer
- python314Packages.phonemizer.dist
- python314Packages.praw
- python314Packages.praw.dist
- python314Packages.prawcore
- python314Packages.prawcore.dist
- python314Packages.segments
- python314Packages.segments.dist
- python314Packages.sopel
- python314Packages.sopel.dist
- python314Packages.svgdigitizer
- python314Packages.svgdigitizer.dist
- python314Packages.wacz
- python314Packages.wacz.dist
- tests.home-assistant-components.reddit
- visidata
- visidata.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 16 packages built:

- python313Packages.betamax-serializers
- python313Packages.betamax-serializers.dist
- python313Packages.praw
- python313Packages.praw.dist
- python313Packages.prawcore
- python313Packages.prawcore.dist
- python313Packages.sopel
- python313Packages.sopel.dist
- python314Packages.betamax-serializers
- python314Packages.betamax-serializers.dist
- python314Packages.praw
- python314Packages.praw.dist
- python314Packages.prawcore
- python314Packages.prawcore.dist
- python314Packages.sopel
- python314Packages.sopel.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 42 packages built:

- py-wacz (python313Packages.wacz)
- py-wacz.dist (python313Packages.wacz.dist)
- python313Packages.betamax-serializers
- python313Packages.betamax-serializers.dist
- python313Packages.csvw
- python313Packages.csvw.dist
- python313Packages.frictionless
- python313Packages.frictionless.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.praw
- python313Packages.praw.dist
- python313Packages.prawcore
- python313Packages.prawcore.dist
- python313Packages.segments
- python313Packages.segments.dist
- python313Packages.sopel
- python313Packages.sopel.dist
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist
- python314Packages.betamax-serializers
- python314Packages.betamax-serializers.dist
- python314Packages.csvw
- python314Packages.csvw.dist
- python314Packages.frictionless
- python314Packages.frictionless.dist
- python314Packages.pandera
- python314Packages.pandera.dist
- python314Packages.praw
- python314Packages.praw.dist
- python314Packages.prawcore
- python314Packages.prawcore.dist
- python314Packages.segments
- python314Packages.segments.dist
- python314Packages.sopel
- python314Packages.sopel.dist
- python314Packages.svgdigitizer
- python314Packages.svgdigitizer.dist
- python314Packages.wacz
- python314Packages.wacz.dist
- visidata
- visidata.dist
