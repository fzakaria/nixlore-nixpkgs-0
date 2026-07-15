From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioredis: migrate to pyproject
Date: Wed, 15 Jul 2026 05:08:21 +0000
Message-ID: <542072.c4977060499@nixpkgs.nixlore.dev>
In-Reply-To: <542072@nixpkgs.nixlore.dev>
References: <542072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542072#issuecomment-4977060499
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`da739d6`](https://github.com/Defelo/nixpkgs-review-gha/commit/da739d6f8aa042c58076aabe30a01639b6ded021))

Command: `nixpkgs-review pr 542072`
Commit: [`94c7b8660d17feed27b3afed09f6939ccbcddd71`](https://github.com/NixOS/nixpkgs/commit/94c7b8660d17feed27b3afed09f6939ccbcddd71) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/94c7b8660d17feed27b3afed09f6939ccbcddd71..pull/542072/head))
Merge: [`b7b39a3d4c41431c95b65e7d3be97a6658bc5525`](https://github.com/NixOS/nixpkgs/commit/b7b39a3d4c41431c95b65e7d3be97a6658bc5525)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/29390403038/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.aioredis
- python313Packages.pytelegrambotapi
- python314Packages.aioredis
- python314Packages.pytelegrambotapi

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.aioredis
- python313Packages.pytelegrambotapi
- python314Packages.aioredis
- python314Packages.pytelegrambotapi

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python313Packages.pytelegrambotapi
- python314Packages.pytelegrambotapi

  :white_check_mark: 2 packages built:

- python313Packages.aioredis
- python314Packages.aioredis
