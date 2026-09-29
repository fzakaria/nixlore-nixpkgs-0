From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mlx: 0.32.0 -> 0.32.1
Date: Tue, 29 Sep 2026 02:44:46 +0000
Message-ID: <568074.c5882649539@nixpkgs.nixlore.dev>
In-Reply-To: <568074@nixpkgs.nixlore.dev>
References: <568074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568074#issuecomment-5882649539
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 568074 --tests`
Commit: `9e36a8e423914c7dfd5abe48971d305e19263a4b`

---
### `x86_64-linux`

  :white_check_mark: 2 tests built:

- python313Packages.mlx.tests.mlxTest
- python314Packages.mlx.tests.mlxTest

  :white_check_mark: 6 packages built:

- python313Packages.mflux
- python313Packages.mlx
- python313Packages.mlx-lm
- python314Packages.mflux
- python314Packages.mlx
- python314Packages.mlx-lm

---
### `aarch64-linux`

  :white_check_mark: 2 tests built:

- python313Packages.mlx.tests.mlxTest
- python314Packages.mlx.tests.mlxTest

  :white_check_mark: 6 packages built:

- python313Packages.mflux
- python313Packages.mlx
- python313Packages.mlx-lm
- python314Packages.mflux
- python314Packages.mlx
- python314Packages.mlx-lm

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- ramalama.tests.podman

  :white_check_mark: 5 tests built:

- python313Packages.mlx.tests.mlxTest
- python314Packages.mlx.tests.mlxTest
- ramalama.tests.mlx
- ramalama.tests.nocontainer
- ramalama.tests.withoutPodman

  :white_check_mark: 7 packages built:

- python313Packages.mflux
- python313Packages.mlx
- python313Packages.mlx-lm
- python314Packages.mflux
- python314Packages.mlx
- python314Packages.mlx-lm
- ramalama
