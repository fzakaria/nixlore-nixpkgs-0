From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] oterm: 0.14.7 -> 0.26.0 + shell completions
Date: Fri, 16 Oct 2026 20:16:51 +0000
Message-ID: <567684.c6223901906@nixpkgs.nixlore.dev>
In-Reply-To: <567684@nixpkgs.nixlore.dev>
References: <567684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567684#issuecomment-6223901906
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 567684`
Commit: [`9ccca4703f3e012d32294e431d12cf876eed0749`](https://github.com/NixOS/nixpkgs/commit/9ccca4703f3e012d32294e431d12cf876eed0749) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9ccca4703f3e012d32294e431d12cf876eed0749..pull/567684/head))
Merge: [`ee516645366a50e7edb9de6112cb495cabac92ac`](https://github.com/NixOS/nixpkgs/commit/ee516645366a50e7edb9de6112cb495cabac92ac)

Triggered by @gaelj (8884632)
Logs: https://github.com/gaelj/nixpkgs-review-gha/actions/runs/38950501116/attempts/1

---
### `x86_64-linux`
:white_check_mark: 13 packages built:

- mcp-nixos
- ha-mcp
- home-assistant-custom-components.ha_mcp_tools
- pdf-mcp
- oterm
- python313Packages.fastmcp
- python313Packages.ha-mcp
- python314Packages.fastmcp
- python314Packages.ha-mcp
- python314Packages.pylitterbot
- python313Packages.pylitterbot
- music-assistant
- tests.home-assistant-components.litterrobot

---
### `aarch64-linux`
:x: 3 packages failed to build:

- python313Packages.fastmcp
- python313Packages.pylitterbot
- python313Packages.ha-mcp
:white_check_mark: 10 packages built:

- home-assistant-custom-components.ha_mcp_tools
- ha-mcp
- mcp-nixos
- pdf-mcp
- oterm
- python314Packages.fastmcp
- python314Packages.ha-mcp
- python314Packages.pylitterbot
- music-assistant
- tests.home-assistant-components.litterrobot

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
