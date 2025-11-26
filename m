From: "andrewgazelka" <andrewgazelka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mgrep: init at 0.1.4
Date: Wed, 26 Nov 2025 19:50:26 +0000
Message-ID: <465347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465347
X-GitHub-Login: andrewgazelka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add mgrep, a semantic grep tool for local files using [Mixedbread](https://mixedbread.com/) embeddings.

## Features

- Semantic search through local files
- Integration with Claude Code, Codex, and OpenCode agents
- MCP server support

## Things done

- [x] Built on x86_64-darwin
- [x] Built on aarch64-darwin
- [ ] Built on x86_64-linux
- [ ] Built on aarch64-linux
- [x] Tested, as applicable
- [x] Tested `nix-build -A mgrep`

## Metadata

Add a 👍 reaction to pull requests you find important.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/465347
base-commit: 801ff551923bf58f888f6c4f6ab88e7251d6f81c
