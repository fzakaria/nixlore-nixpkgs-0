From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.primp: fix deprecated pytestFlagsArray flag
Date: Fri, 01 May 2026 14:52:34 +0000
Message-ID: <515474.c4359877370@nixpkgs.nixlore.dev>
In-Reply-To: <515474@nixpkgs.nixlore.dev>
References: <515474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515474#issuecomment-4359877370
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 515474`
Commit: [`3b99d45c86c5b2dcc42fd7f76b89545d1eabdd1a`](https://github.com/NixOS/nixpkgs/commit/3b99d45c86c5b2dcc42fd7f76b89545d1eabdd1a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3b99d45c86c5b2dcc42fd7f76b89545d1eabdd1a..pull/515474/head))
Merge: [`8fd130dbd8a3d034e0b5b7459935794b111e48b2`](https://github.com/NixOS/nixpkgs/commit/8fd130dbd8a3d034e0b5b7459935794b111e48b2)

Logs: https://github.com/returntoreality/nixpkgs-review-gha/actions/runs/25215192658

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.txtai
- python314Packages.txtai.dist

  :white_check_mark: 16 packages built:

- open-webui
- open-webui.dist
- python313Packages.ddgs
- python313Packages.ddgs.dist
- python313Packages.primp
- python313Packages.primp.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python314Packages.ddgs
- python314Packages.ddgs.dist
- python314Packages.primp
- python314Packages.primp.dist
- python314Packages.smolagents
- python314Packages.smolagents.dist

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- open-webui
- open-webui.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python314Packages.txtai
- python314Packages.txtai.dist

  :white_check_mark: 12 packages built:

- python313Packages.ddgs
- python313Packages.ddgs.dist
- python313Packages.primp
- python313Packages.primp.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python314Packages.ddgs
- python314Packages.ddgs.dist
- python314Packages.primp
- python314Packages.primp.dist
- python314Packages.smolagents
- python314Packages.smolagents.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.smolagents
- python313Packages.smolagents.dist
- python314Packages.smolagents
- python314Packages.smolagents.dist

  :white_check_mark: 8 packages built:

- python313Packages.ddgs
- python313Packages.ddgs.dist
- python313Packages.primp
- python313Packages.primp.dist
- python314Packages.ddgs
- python314Packages.ddgs.dist
- python314Packages.primp
- python314Packages.primp.dist
