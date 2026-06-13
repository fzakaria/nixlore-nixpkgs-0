From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.primp: remove Cargo.lock
Date: Sat, 13 Jun 2026 00:43:49 +0000
Message-ID: <530013.c4696795152@nixpkgs.nixlore.dev>
In-Reply-To: <530013@nixpkgs.nixlore.dev>
References: <530013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530013#issuecomment-4696795152
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 530013`
Commit: [`17094c7888874da144daf511abbbe5a49066df3c`](https://github.com/NixOS/nixpkgs/commit/17094c7888874da144daf511abbbe5a49066df3c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/17094c7888874da144daf511abbbe5a49066df3c..pull/530013/head))
Merge: [`c23757d18c2a943e16e776c5f175ced28ed1a17b`](https://github.com/NixOS/nixpkgs/commit/c23757d18c2a943e16e776c5f175ced28ed1a17b)

Logs: https://github.com/drawbu/nixpkgs-review-gha/actions/runs/27223733792

---
### `x86_64-linux`

  :white_check_mark: 18 packages built:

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
- python314Packages.txtai
- python314Packages.txtai.dist

---
### `aarch64-linux`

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
