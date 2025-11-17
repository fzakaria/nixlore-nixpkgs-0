From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ddgs: 9.6.1 -> 9.10.0
Date: Mon, 17 Nov 2025 04:22:38 +0000
Message-ID: <460212.c3539895788@nixpkgs.nixlore.dev>
In-Reply-To: <460212@nixpkgs.nixlore.dev>
References: <460212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460212#issuecomment-3539895788
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 460212`
Commit: [`ba05af1fc564cb1700ec9065564505d2be589342`](https://github.com/NixOS/nixpkgs/commit/ba05af1fc564cb1700ec9065564505d2be589342) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ba05af1fc564cb1700ec9065564505d2be589342..pull/460212/head))
Merge: [`13bffe0eeffaf3e3d04dcf97d5c30f1e4daa9e83`](https://github.com/NixOS/nixpkgs/commit/13bffe0eeffaf3e3d04dcf97d5c30f1e4daa9e83)

Logs: https://github.com/drawbu/nixpkgs-review-gha/actions/runs/19417158969

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- open-webui
- open-webui.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.txtai
- python313Packages.txtai.dist

  :white_check_mark: 4 packages built:

- python312Packages.ddgs
- python312Packages.ddgs.dist
- python313Packages.ddgs
- python313Packages.ddgs.dist

---
### `aarch64-linux`

  :x: 10 packages failed to build:

- open-webui
- open-webui.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.txtai
- python313Packages.txtai.dist

  :white_check_mark: 4 packages built:

- python312Packages.ddgs
- python312Packages.ddgs.dist
- python313Packages.ddgs
- python313Packages.ddgs.dist

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.smolagents
- python312Packages.smolagents.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist

  :white_check_mark: 4 packages built:

- python312Packages.ddgs
- python312Packages.ddgs.dist
- python313Packages.ddgs
- python313Packages.ddgs.dist
