From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] oterm: 0.14.7 -> 0.26.0 + shell completions
Date: Fri, 16 Oct 2026 16:32:41 +0000
Message-ID: <567684.c6220067725@nixpkgs.nixlore.dev>
In-Reply-To: <567684@nixpkgs.nixlore.dev>
References: <567684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567684#issuecomment-6220067725
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 567684`
Commit: [`e36bb60486f91099541cea652425d3560797f92b`](https://github.com/NixOS/nixpkgs/commit/e36bb60486f91099541cea652425d3560797f92b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e36bb60486f91099541cea652425d3560797f92b..pull/567684/head))
Merge: [`bb9d57a45798bc3249a061fa83b56cbf20d689a8`](https://github.com/NixOS/nixpkgs/commit/bb9d57a45798bc3249a061fa83b56cbf20d689a8)

Triggered by @gaelj (8884632)
Logs: https://github.com/gaelj/nixpkgs-review-gha/actions/runs/38921460574/attempts/1

---
### `x86_64-linux`
:x: 7 packages failed to build:

- mcp-nixos
- ha-mcp
- pdf-mcp
- python314Packages.fastmcp
- python314Packages.ha-mcp
- python314Packages.pylitterbot
- music-assistant
:white_check_mark: 6 packages built:

- home-assistant-custom-components.ha_mcp_tools
- oterm
- python313Packages.fastmcp
- python313Packages.ha-mcp
- python313Packages.pylitterbot
- tests.home-assistant-components.litterrobot

---
### `aarch64-linux`
:white_check_mark: 13 packages built:

- home-assistant-custom-components.ha_mcp_tools
- ha-mcp
- mcp-nixos
- pdf-mcp
- oterm
- python313Packages.fastmcp
- python313Packages.ha-mcp
- python314Packages.fastmcp
- python314Packages.ha-mcp
- python313Packages.pylitterbot
- python314Packages.pylitterbot
- tests.home-assistant-components.litterrobot
- music-assistant

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 10 packages built:

- ha-mcp
- mcp-nixos
- oterm
- pdf-mcp
- python313Packages.fastmcp
- python313Packages.ha-mcp
- python313Packages.pylitterbot
- python314Packages.fastmcp
- python314Packages.ha-mcp
- python314Packages.pylitterbot
