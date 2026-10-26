From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] oterm: 0.14.7 -> 0.26.0 + shell completions
Date: Mon, 26 Oct 2026 02:13:05 +0000
Message-ID: <567684.c6406701567@nixpkgs.nixlore.dev>
In-Reply-To: <567684@nixpkgs.nixlore.dev>
References: <567684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567684#issuecomment-6406701567
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 567684`
Commit: [`58ba9ce3445ebfd8f536e43fb96e71291e897b6b`](https://github.com/NixOS/nixpkgs/commit/58ba9ce3445ebfd8f536e43fb96e71291e897b6b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/58ba9ce3445ebfd8f536e43fb96e71291e897b6b..pull/567684/head))
Merge: [`ebee2fb2903e114a1ff999119bb6dad947bae4eb`](https://github.com/NixOS/nixpkgs/commit/ebee2fb2903e114a1ff999119bb6dad947bae4eb)

Triggered by @gaelj (8884632)
Logs: https://github.com/gaelj/nixpkgs-review-gha/actions/runs/40234310647/attempts/1

---
### `x86_64-linux`
:x: 4 packages failed to build:

- hindsight-api-slim
- python313Packages.fastmcp
- python313Packages.ha-mcp
- python313Packages.pylitterbot
:white_check_mark: 13 packages built:

- ha-mcp
- home-assistant-custom-components.ha_mcp_tools
- mcp-nixos
- oterm
- pdf-mcp
- powerview
- music-assistant
- python313Packages.fastmcp-slim
- python314Packages.fastmcp
- python314Packages.fastmcp-slim
- python314Packages.ha-mcp
- python314Packages.pylitterbot
- tests.home-assistant-components.litterrobot

---
### `aarch64-linux`
:x: 1 package failed to build:

- hindsight-api-slim
:white_check_mark: 16 packages built:

- ha-mcp
- home-assistant-custom-components.ha_mcp_tools
- oterm
- pdf-mcp
- mcp-nixos
- powerview
- python313Packages.fastmcp-slim
- python313Packages.fastmcp
- python313Packages.ha-mcp
- python314Packages.fastmcp
- python314Packages.fastmcp-slim
- python314Packages.ha-mcp
- python314Packages.pylitterbot
- python313Packages.pylitterbot
- tests.home-assistant-components.litterrobot
- music-assistant

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- hindsight-api-slim
:white_check_mark: 13 packages built:

- ha-mcp
- mcp-nixos
- oterm
- pdf-mcp
- powerview
- python313Packages.fastmcp
- python313Packages.fastmcp-slim
- python313Packages.ha-mcp
- python313Packages.pylitterbot
- python314Packages.fastmcp
- python314Packages.fastmcp-slim
- python314Packages.ha-mcp
- python314Packages.pylitterbot
