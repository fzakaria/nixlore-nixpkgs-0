From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.mlx{,-bin,-metal}: add Darwin wheel packaging
Date: Fri, 25 Sep 2026 16:49:47 +0000
Message-ID: <524484.c5836106081@nixpkgs.nixlore.dev>
In-Reply-To: <524484@nixpkgs.nixlore.dev>
References: <524484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524484#issuecomment-5836106081
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 524484 --tests`
Commit: `47bdbbda4fb1ea123feb4cc36c623f9a05ec2a69`

---
### `aarch64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- python313Packages.mlx-bin.tests.override
- python313Packages.mlx-bin.tests.overrideDerivation
- python314Packages.mlx-bin.tests.override
- python314Packages.mlx-bin.tests.overrideDerivation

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
