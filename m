From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.azure-mgmt-loganalytics: migrate to pyproject
Date: Fri, 05 Jun 2026 18:42:19 +0000
Message-ID: <528505.c4634461381@nixpkgs.nixlore.dev>
In-Reply-To: <528505@nixpkgs.nixlore.dev>
References: <528505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528505#issuecomment-4634461381
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528505`
Commit: [`d9b333e7839893973506921085e440b213f1a1b2`](https://github.com/NixOS/nixpkgs/commit/d9b333e7839893973506921085e440b213f1a1b2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d9b333e7839893973506921085e440b213f1a1b2..pull/528505/head))
Merge: [`9e13d2f5b100304f789029d4bbbf53b904521d63`](https://github.com/NixOS/nixpkgs/commit/9e13d2f5b100304f789029d4bbbf53b904521d63)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/27029862846

---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- aks-mcp-server
- azure-cli
- azure-cli.dist
- prowler
- prowler.dist
- python313Packages.azure-mgmt-loganalytics
- python313Packages.azure-mgmt-loganalytics.dist
- python314Packages.azure-mgmt-loganalytics
- python314Packages.azure-mgmt-loganalytics.dist
- vscode-extensions.ms-azuretools.vscode-bicep

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- aks-mcp-server
- azure-cli
- azure-cli.dist
- prowler
- prowler.dist
- python313Packages.azure-mgmt-loganalytics
- python313Packages.azure-mgmt-loganalytics.dist
- python314Packages.azure-mgmt-loganalytics
- python314Packages.azure-mgmt-loganalytics.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 8 packages built:

- aks-mcp-server
- azure-cli
- azure-cli.dist
- python313Packages.azure-mgmt-loganalytics
- python313Packages.azure-mgmt-loganalytics.dist
- python314Packages.azure-mgmt-loganalytics
- python314Packages.azure-mgmt-loganalytics.dist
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
- python313Packages.azure-mgmt-loganalytics
- python313Packages.azure-mgmt-loganalytics.dist
- python314Packages.azure-mgmt-loganalytics
- python314Packages.azure-mgmt-loganalytics.dist
- vscode-extensions.ms-azuretools.vscode-bicep
