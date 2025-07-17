From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pgvector: temporarily disable checkPhase
Date: Thu, 17 Jul 2025 13:03:59 +0000
Message-ID: <426048.c3083999349@nixpkgs.nixlore.dev>
In-Reply-To: <426048@nixpkgs.nixlore.dev>
References: <426048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426048#issuecomment-3083999349
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 426048 --skip-package-regex .*private-gpt.*`
Commit: `6dee2b6377c673da32fdc08289f59c304a77043f`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.txtai
- python312Packages.txtai.dist
- python313Packages.txtai
- python313Packages.txtai.dist

  :white_check_mark: 22 packages built:

- open-webui
- open-webui.dist
- python312Packages.langgraph
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-postgres.dist
- python312Packages.langgraph-prebuilt
- python312Packages.langgraph-prebuilt.dist
- python312Packages.langgraph.dist
- python312Packages.llama-index-vector-stores-postgres
- python312Packages.llama-index-vector-stores-postgres.dist
- python312Packages.pgvector
- python312Packages.pgvector.dist
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-postgres.dist
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-prebuilt.dist
- python313Packages.langgraph.dist
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-postgres.dist
- python313Packages.pgvector
- python313Packages.pgvector.dist

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python312Packages.txtai
- python312Packages.txtai.dist
- python313Packages.txtai
- python313Packages.txtai.dist

  :white_check_mark: 20 packages built:

- python312Packages.langgraph
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-postgres.dist
- python312Packages.langgraph-prebuilt
- python312Packages.langgraph-prebuilt.dist
- python312Packages.langgraph.dist
- python312Packages.llama-index-vector-stores-postgres
- python312Packages.llama-index-vector-stores-postgres.dist
- python312Packages.pgvector
- python312Packages.pgvector.dist
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-postgres.dist
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-prebuilt.dist
- python313Packages.langgraph.dist
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-postgres.dist
- python313Packages.pgvector
- python313Packages.pgvector.dist

---
### `aarch64-darwin`

  :white_check_mark: 10 packages built:

- open-webui
- open-webui.dist
- python312Packages.llama-index-vector-stores-postgres
- python312Packages.llama-index-vector-stores-postgres.dist
- python312Packages.pgvector
- python312Packages.pgvector.dist
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-postgres.dist
- python313Packages.pgvector
- python313Packages.pgvector.dist
