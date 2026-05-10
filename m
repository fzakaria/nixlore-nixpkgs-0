From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mat2: fix tests under python 3.14
Date: Sun, 10 May 2026 14:08:43 +0000
Message-ID: <518707.c4415485459@nixpkgs.nixlore.dev>
In-Reply-To: <518707@nixpkgs.nixlore.dev>
References: <518707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518707#issuecomment-4415485459
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518707`
Commit: [`1466aefb5e9d89cd37b928b04adb54ec57b83871`](https://github.com/NixOS/nixpkgs/commit/1466aefb5e9d89cd37b928b04adb54ec57b83871) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1466aefb5e9d89cd37b928b04adb54ec57b83871..pull/518707/head))
Merge: [`0dbced3e0660442858382cb0e1047b1c8d972c6e`](https://github.com/NixOS/nixpkgs/commit/0dbced3e0660442858382cb0e1047b1c8d972c6e)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/25630567368

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- mat2 (python313Packages.mat2)
- mat2.dist (python313Packages.mat2.dist)
- metadata-cleaner
- python314Packages.mat2
- python314Packages.mat2.dist
- tests.config-nix-unit

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- mat2 (python313Packages.mat2)
- mat2.dist (python313Packages.mat2.dist)
- metadata-cleaner
- python314Packages.mat2
- python314Packages.mat2.dist
- tests.config-nix-unit

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- metadata-cleaner

  :white_check_mark: 5 packages built:

- mat2 (python313Packages.mat2)
- mat2.dist (python313Packages.mat2.dist)
- python314Packages.mat2
- python314Packages.mat2.dist
- tests.config-nix-unit

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- metadata-cleaner

  :white_check_mark: 5 packages built:

- mat2 (python313Packages.mat2)
- mat2.dist (python313Packages.mat2.dist)
- python314Packages.mat2
- python314Packages.mat2.dist
- tests.config-nix-unit
