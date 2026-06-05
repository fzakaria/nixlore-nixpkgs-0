From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.azure-mgmt-cdn: migrate to pyproject
Date: Fri, 05 Jun 2026 07:24:50 +0000
Message-ID: <528245.c4629172245@nixpkgs.nixlore.dev>
In-Reply-To: <528245@nixpkgs.nixlore.dev>
References: <528245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528245#issuecomment-4629172245
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528245`
Commit: [`95b0332e982393daeb32b489ca9ea5976fc2ea0a`](https://github.com/NixOS/nixpkgs/commit/95b0332e982393daeb32b489ca9ea5976fc2ea0a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/95b0332e982393daeb32b489ca9ea5976fc2ea0a..pull/528245/head))
Merge: [`16ebdf83572c26e68d64fefa84715a6f8be8ba29`](https://github.com/NixOS/nixpkgs/commit/16ebdf83572c26e68d64fefa84715a6f8be8ba29)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/27001259357

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- aks-mcp-server
- azure-cli
- azure-cli.dist
- vscode-extensions.ms-azuretools.vscode-bicep

  :white_check_mark: 4 packages built:

- python313Packages.azure-mgmt-cdn
- python313Packages.azure-mgmt-cdn.dist
- python314Packages.azure-mgmt-cdn
- python314Packages.azure-mgmt-cdn.dist

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- aks-mcp-server
- azure-cli
- azure-cli.dist

  :white_check_mark: 4 packages built:

- python313Packages.azure-mgmt-cdn
- python313Packages.azure-mgmt-cdn.dist
- python314Packages.azure-mgmt-cdn
- python314Packages.azure-mgmt-cdn.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- aks-mcp-server
- azure-cli
- azure-cli.dist
- vscode-extensions.ms-azuretools.vscode-bicep

  :white_check_mark: 4 packages built:

- python313Packages.azure-mgmt-cdn
- python313Packages.azure-mgmt-cdn.dist
- python314Packages.azure-mgmt-cdn
- python314Packages.azure-mgmt-cdn.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- aks-mcp-server
- azure-cli
- azure-cli.dist
- vscode-extensions.ms-azuretools.vscode-bicep

  :white_check_mark: 4 packages built:

- python313Packages.azure-mgmt-cdn
- python313Packages.azure-mgmt-cdn.dist
- python314Packages.azure-mgmt-cdn
- python314Packages.azure-mgmt-cdn.dist
