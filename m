From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.mcp: use mcp_1 on incompatible dependents
Date: Thu, 05 Nov 2026 06:27:38 +0000
Message-ID: <583437.c6651380450@nixpkgs.nixlore.dev>
In-Reply-To: <583437@nixpkgs.nixlore.dev>
References: <583437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583437#issuecomment-6651380450
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8e518bc`](https://github.com/Defelo/nixpkgs-review-gha/commit/8e518bcdad177537b572b2450ea2e67df0dc24f4))

Command: `nixpkgs-review pr 583437`
Commit: [`0b18bc1a1642989aa9ba6d07d2dc09a508a5c8b0`](https://github.com/NixOS/nixpkgs/commit/0b18bc1a1642989aa9ba6d07d2dc09a508a5c8b0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0b18bc1a1642989aa9ba6d07d2dc09a508a5c8b0..pull/583437/head))
Merge: [`7c532c4615cdb0ed9a2c0de9521ef560e510f241`](https://github.com/NixOS/nixpkgs/commit/7c532c4615cdb0ed9a2c0de9521ef560e510f241)

Triggered by @brudel (31035681)
Logs: https://github.com/brudel/nixpkgs-review-gha/actions/runs/41977093511/attempts/1

---
### `x86_64-linux`
:x: 13 packages failed to build:

- aider-chat
- aider-chat-with-bedrock
- aider-chat-with-browser
- aider-chat-with-help
- aider-chat-full
- aider-chat-with-playwright
- atopile
- crewai
- route-detect
- semgrep
- mobsf
- swaggerhole
- whispers
:white_check_mark: 16 packages built:

- adscan
- cai
- glitchtip
- gnome-frog
- mcp-reva
- mcp-clickhouse
- hindsight-api-slim
- newelle
- obliteratus
- pdf-mcp
- powerview
- rembg
- tftui
- user-scanner
- vectorcode
- vimPlugins.vectorcode-nvim

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 9 packages failed to build:

- aider-chat
- aider-chat-full
- aider-chat-with-bedrock
- aider-chat-with-browser
- aider-chat-with-help
- aider-chat-with-playwright
- tftui
- vectorcode
- vimPlugins.vectorcode-nvim
:white_check_mark: 12 packages built:

- cai
- hindsight-api-slim
- mcp-clickhouse
- mcp-reva
- pdf-mcp
- powerview
- rembg
- route-detect
- semgrep
- swaggerhole
- user-scanner
- whispers
