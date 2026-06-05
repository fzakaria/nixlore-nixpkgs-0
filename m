From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.azure-mgmt-sql: migrate to pyproject
Date: Fri, 05 Jun 2026 14:49:21 +0000
Message-ID: <528395.c4632802232@nixpkgs.nixlore.dev>
In-Reply-To: <528395@nixpkgs.nixlore.dev>
References: <528395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528395#issuecomment-4632802232
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528395`
Commit: [`9def3a27a9e05a0d6f125e18c0451ceba0bb5279`](https://github.com/NixOS/nixpkgs/commit/9def3a27a9e05a0d6f125e18c0451ceba0bb5279) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9def3a27a9e05a0d6f125e18c0451ceba0bb5279..pull/528395/head))
Merge: [`850997fa7e2d94d16d0bb00fcf095078120243d8`](https://github.com/NixOS/nixpkgs/commit/850997fa7e2d94d16d0bb00fcf095078120243d8)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/27015781219

---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- aks-mcp-server
- azure-cli
- azure-cli.dist
- prowler
- prowler.dist
- python313Packages.azure-mgmt-sql
- python313Packages.azure-mgmt-sql.dist
- python314Packages.azure-mgmt-sql
- python314Packages.azure-mgmt-sql.dist
- vscode-extensions.ms-azuretools.vscode-bicep

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- aks-mcp-server
- azure-cli
- azure-cli.dist
- prowler
- prowler.dist
- python313Packages.azure-mgmt-sql
- python313Packages.azure-mgmt-sql.dist
- python314Packages.azure-mgmt-sql
- python314Packages.azure-mgmt-sql.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 8 packages built:

- aks-mcp-server
- azure-cli
- azure-cli.dist
- python313Packages.azure-mgmt-sql
- python313Packages.azure-mgmt-sql.dist
- python314Packages.azure-mgmt-sql
- python314Packages.azure-mgmt-sql.dist
- vscode-extensions.ms-azuretools.vscode-bicep

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- prowler
- prowler.dist

  :white_check_mark: 8 packages built:

- aks-mcp-server
- azure-cli
- azure-cli.dist
- python313Packages.azure-mgmt-sql
- python313Packages.azure-mgmt-sql.dist
- python314Packages.azure-mgmt-sql
- python314Packages.azure-mgmt-sql.dist
- vscode-extensions.ms-azuretools.vscode-bicep
