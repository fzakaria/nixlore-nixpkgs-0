From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlx-{bin,metal}: 0.32.0 -> 0.32.4
Date: Sat, 10 Oct 2026 16:01:31 +0000
Message-ID: <572522.c6099430899@nixpkgs.nixlore.dev>
In-Reply-To: <572522@nixpkgs.nixlore.dev>
References: <572522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572522#issuecomment-6099430899
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`6329a68`](https://github.com/Defelo/nixpkgs-review-gha/commit/6329a68ddf674cb91eb7025970c78a36d6b10399))

Command: `nixpkgs-review pr 572522 --tests`
Commit: [`1d91fdf3ff642b59b43ad9216e0611f3c0b7385b`](https://github.com/NixOS/nixpkgs/commit/1d91fdf3ff642b59b43ad9216e0611f3c0b7385b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1d91fdf3ff642b59b43ad9216e0611f3c0b7385b..pull/572522/head))
Merge: [`c6d2340b20faa80f37c0c6b61614cf867778870c`](https://github.com/NixOS/nixpkgs/commit/c6d2340b20faa80f37c0c6b61614cf867778870c)

Triggered by @kinnrai (72676584)
Logs: https://github.com/kinnrai/nixpkgs-review-gha/actions/runs/38065664909/attempts/1

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 2 packages failed to build:

- python313Packages.mlx-bin.tests.pythonEnv
- python314Packages.mlx-bin.tests.pythonEnv
:white_check_mark: 2 tests built:

- python313Packages.mlx-bin.tests.mlxTest
- python314Packages.mlx-bin.tests.mlxTest
:white_check_mark: 8 packages built:

- python313Packages.mlx-bin
- python313Packages.mlx-metal
- python313Packages.mlx-metal-macos15
- python313Packages.mlx-metal-macos26
- python314Packages.mlx-bin
- python314Packages.mlx-metal
- python314Packages.mlx-metal-macos15
- python314Packages.mlx-metal-macos26
