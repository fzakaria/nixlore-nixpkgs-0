From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sentence-transformers: 5.6.1 -> 5.7.0
Date: Sat, 08 Aug 2026 11:08:11 +0000
Message-ID: <550342.c5225832047@nixpkgs.nixlore.dev>
In-Reply-To: <550342@nixpkgs.nixlore.dev>
References: <550342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550342#issuecomment-5225832047
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550342`
Commit: `49f24dc527f8968f9e4f4e570594969a4b2693c5`

---
### `x86_64-linux`

  :white_check_mark: 21 packages built:

- aider-chat-full
- aider-chat-with-help
- open-webui
- paperless-ngx
- python313Packages.daft
- python313Packages.langchain-huggingface
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llm-sentence-transformers
- python313Packages.manifest-ml
- python313Packages.sentence-transformers
- python313Packages.txtai
- python314Packages.daft
- python314Packages.langchain-huggingface
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llm-sentence-transformers
- python314Packages.manifest-ml
- python314Packages.sentence-transformers
- python314Packages.txtai
- tests.config-nix-unit
- vectorcode
- vimPlugins.vectorcode-nvim

---
### `aarch64-linux`

  :white_check_mark: 19 packages built:

- aider-chat-full
- aider-chat-with-help
- open-webui
- paperless-ngx
- python313Packages.daft
- python313Packages.langchain-huggingface
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llm-sentence-transformers
- python313Packages.manifest-ml
- python313Packages.sentence-transformers
- python313Packages.txtai
- python314Packages.daft
- python314Packages.langchain-huggingface
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llm-sentence-transformers
- python314Packages.manifest-ml
- python314Packages.sentence-transformers
- python314Packages.txtai
- tests.config-nix-unit

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- python313Packages.daft
- python314Packages.daft
- tests.config-nix-unit

  :white_check_mark: 16 packages built:

- aider-chat-full
- aider-chat-with-help
- open-webui
- paperless-ngx
- python313Packages.langchain-huggingface
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llm-sentence-transformers
- python313Packages.manifest-ml
- python313Packages.sentence-transformers
- python314Packages.langchain-huggingface
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llm-sentence-transformers
- python314Packages.manifest-ml
- python314Packages.sentence-transformers
- vectorcode
- vimPlugins.vectorcode-nvim

---

tests.config-nix-unit
<pre>error: filesystem error: in posix_stat: failed to determine attributes for the specified path: Operation not permitted [&quot;/nix/var/nix/profiles/per-user/root/channels&quot;]</pre>
