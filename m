From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chromadb: disable test that hangs on Darwin in CI
Date: Sun, 23 Nov 2025 00:10:57 +0000
Message-ID: <464139.c3567178556@nixpkgs.nixlore.dev>
In-Reply-To: <464139@nixpkgs.nixlore.dev>
References: <464139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464139#issuecomment-3567178556
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 464139`
Commit: `4b6ae0156ed00a7f6c48b1c546f2e5f544968734`

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python312Packages.llama-index
- python312Packages.llama-index.dist
- python313Packages.llama-index
- python313Packages.llama-index.dist

  :white_check_mark: 18 packages built:

- python312Packages.chromadb
- python312Packages.chromadb.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.llama-index-cli
- python312Packages.llama-index-cli.dist
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-chroma.dist
- python313Packages.chromadb
- python313Packages.chromadb.dist
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist
- python313Packages.llama-index-cli
- python313Packages.llama-index-cli.dist
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma.dist
- seagoat
- seagoat.dist
