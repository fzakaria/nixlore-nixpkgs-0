From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.torchdiffeq: migrate to pyproject
Date: Sun, 30 Aug 2026 13:22:27 +0000
Message-ID: <557992.c5468943244@nixpkgs.nixlore.dev>
In-Reply-To: <557992@nixpkgs.nixlore.dev>
References: <557992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557992#issuecomment-5468943244
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`da739d6`](https://github.com/Defelo/nixpkgs-review-gha/commit/da739d6f8aa042c58076aabe30a01639b6ded021))

Command: `nixpkgs-review pr 557992`
Commit: [`2547f45722a6f4e93915a3c1c7bd7dbcc5de0e48`](https://github.com/NixOS/nixpkgs/commit/2547f45722a6f4e93915a3c1c7bd7dbcc5de0e48) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2547f45722a6f4e93915a3c1c7bd7dbcc5de0e48..pull/557992/head))
Merge: [`71f8767333b57d7316bc745553e57488b5fae919`](https://github.com/NixOS/nixpkgs/commit/71f8767333b57d7316bc745553e57488b5fae919)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/33310450310/attempts/1

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.k-diffusion
- python314Packages.k-diffusion

  :white_check_mark: 2 packages built:

- python313Packages.torchdiffeq
- python314Packages.torchdiffeq

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.k-diffusion
- python313Packages.torchdiffeq
- python314Packages.k-diffusion
- python314Packages.torchdiffeq

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python313Packages.k-diffusion
- python314Packages.k-diffusion

  :white_check_mark: 2 packages built:

- python313Packages.torchdiffeq
- python314Packages.torchdiffeq
