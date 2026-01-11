From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.langchain-mongodb: 0.9.0 -> 0.10.0
Date: Sun, 11 Jan 2026 01:29:30 +0000
Message-ID: <478833.c3733800341@nixpkgs.nixlore.dev>
In-Reply-To: <478833@nixpkgs.nixlore.dev>
References: <478833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478833#issuecomment-3733800341
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`x86_64-darwin` is broken due to some thrift tests failing, i.e., unrelated.

## `nixpkgs-review` result for [#478833](https://github.com/NixOS/nixpkgs/pull/478833)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 478833`
Commit: [`3d4df2fc15c06eaeb18dabc28bb342bb7cbc474c`](https://github.com/NixOS/nixpkgs/commit/3d4df2fc15c06eaeb18dabc28bb342bb7cbc474c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3d4df2fc15c06eaeb18dabc28bb342bb7cbc474c..pull/478833/head))
Merge: [`cd36ce167d690f075c11d1c51c22943f3d1799b8`](https://github.com/NixOS/nixpkgs/commit/cd36ce167d690f075c11d1c51c22943f3d1799b8)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/20886638867

---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- python313Packages.langchain-mongodb
- python313Packages.langchain-mongodb.dist
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-mongodb.dist
- python313Packages.langgraph-store-mongodb
- python313Packages.langgraph-store-mongodb.dist
- python314Packages.langchain-mongodb
- python314Packages.langchain-mongodb.dist
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-mongodb.dist
- python314Packages.langgraph-store-mongodb
- python314Packages.langgraph-store-mongodb.dist

---
### `aarch64-linux`

  :white_check_mark: 12 packages built:

- python313Packages.langchain-mongodb
- python313Packages.langchain-mongodb.dist
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-mongodb.dist
- python313Packages.langgraph-store-mongodb
- python313Packages.langgraph-store-mongodb.dist
- python314Packages.langchain-mongodb
- python314Packages.langchain-mongodb.dist
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-mongodb.dist
- python314Packages.langgraph-store-mongodb
- python314Packages.langgraph-store-mongodb.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 12 packages failed to build:

- python313Packages.langchain-mongodb
- python313Packages.langchain-mongodb.dist
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-mongodb.dist
- python313Packages.langgraph-store-mongodb
- python313Packages.langgraph-store-mongodb.dist
- python314Packages.langchain-mongodb
- python314Packages.langchain-mongodb.dist
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-mongodb.dist
- python314Packages.langgraph-store-mongodb
- python314Packages.langgraph-store-mongodb.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 12 packages built:

- python313Packages.langchain-mongodb
- python313Packages.langchain-mongodb.dist
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-mongodb.dist
- python313Packages.langgraph-store-mongodb
- python313Packages.langgraph-store-mongodb.dist
- python314Packages.langchain-mongodb
- python314Packages.langchain-mongodb.dist
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-mongodb.dist
- python314Packages.langgraph-store-mongodb
- python314Packages.langgraph-store-mongodb.dist
