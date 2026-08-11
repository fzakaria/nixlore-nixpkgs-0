From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastmcp: 3.3.1 -> 3.4.7
Date: Tue, 11 Aug 2026 21:16:10 +0000
Message-ID: <550844.c5258951405@nixpkgs.nixlore.dev>
In-Reply-To: <550844@nixpkgs.nixlore.dev>
References: <550844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550844#issuecomment-5258951405
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 550844`
Commit: [`6af365fb70b73d0afc67397ab5b5689a76a943ec`](https://github.com/NixOS/nixpkgs/commit/6af365fb70b73d0afc67397ab5b5689a76a943ec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6af365fb70b73d0afc67397ab5b5689a76a943ec..pull/550844/head))
Merge: [`f7235c3bf82395c2a4b7e72ac5961c19cc871e32`](https://github.com/NixOS/nixpkgs/commit/f7235c3bf82395c2a4b7e72ac5961c19cc871e32)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/31535298328/attempts/1

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- tests.config-nix-unit

  :x: 2 packages failed to build:

- python313Packages.fastmcp
- python313Packages.pylitterbot

  :white_check_mark: 10 packages built:

- ha-mcp
- mcp-nixos
- music-assistant
- oterm
- pdf-mcp
- python313Packages.fastmcp-slim
- python314Packages.fastmcp
- python314Packages.fastmcp-slim
- python314Packages.pylitterbot
- tests.home-assistant-components.litterrobot

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- tests.config-nix-unit

  :x: 8 packages failed to build:

- ha-mcp
- mcp-nixos
- music-assistant
- oterm
- pdf-mcp
- python314Packages.fastmcp
- python314Packages.pylitterbot
- tests.home-assistant-components.litterrobot

  :white_check_mark: 4 packages built:

- python313Packages.fastmcp
- python313Packages.fastmcp-slim
- python313Packages.pylitterbot
- python314Packages.fastmcp-slim

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- tests.config-nix-unit

  :x: 2 packages failed to build:

- python313Packages.pylitterbot
- python314Packages.pylitterbot

  :white_check_mark: 8 packages built:

- ha-mcp
- mcp-nixos
- oterm
- pdf-mcp
- python313Packages.fastmcp
- python313Packages.fastmcp-slim
- python314Packages.fastmcp
- python314Packages.fastmcp-slim
