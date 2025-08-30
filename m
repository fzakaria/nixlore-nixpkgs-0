From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.spdx-tools: fix tests
Date: Sat, 30 Aug 2025 00:18:27 +0000
Message-ID: <438427.c3238750638@nixpkgs.nixlore.dev>
In-Reply-To: <438427@nixpkgs.nixlore.dev>
References: <438427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438427#issuecomment-3238750638
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 438427`
Commit: [`d7a76925c1a909d3f7b0f1e2160d693f256cd5fd`](https://github.com/NixOS/nixpkgs/commit/d7a76925c1a909d3f7b0f1e2160d693f256cd5fd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d7a76925c1a909d3f7b0f1e2160d693f256cd5fd..pull/438427/head))
Merge: [`d8ade05cef2548a459f016170b4a2b9c1ca782d3`](https://github.com/NixOS/nixpkgs/commit/d8ade05cef2548a459f016170b4a2b9c1ca782d3)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/17336680298

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- checkov
- checkov.dist
- strictdoc
- strictdoc.dist

  :white_check_mark: 8 packages built:

- python312Packages.scancode-toolkit
- python312Packages.scancode-toolkit.dist
- python312Packages.spdx-tools
- python312Packages.spdx-tools.dist
- python313Packages.scancode-toolkit
- python313Packages.scancode-toolkit.dist
- python313Packages.spdx-tools
- python313Packages.spdx-tools.dist

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- checkov
- checkov.dist
- strictdoc
- strictdoc.dist

  :white_check_mark: 8 packages built:

- python312Packages.scancode-toolkit
- python312Packages.scancode-toolkit.dist
- python312Packages.spdx-tools
- python312Packages.spdx-tools.dist
- python313Packages.scancode-toolkit
- python313Packages.scancode-toolkit.dist
- python313Packages.spdx-tools
- python313Packages.spdx-tools.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- checkov
- checkov.dist

  :white_check_mark: 4 packages built:

- python312Packages.spdx-tools
- python312Packages.spdx-tools.dist
- python313Packages.spdx-tools
- python313Packages.spdx-tools.dist

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- checkov
- checkov.dist

  :white_check_mark: 4 packages built:

- python312Packages.spdx-tools
- python312Packages.spdx-tools.dist
- python313Packages.spdx-tools
- python313Packages.spdx-tools.dist
