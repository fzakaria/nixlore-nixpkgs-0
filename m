From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ipv8-rust-tunnels: enable pyo3 abi3 forward compat for python 3.14
Date: Mon, 11 May 2026 08:06:29 +0000
Message-ID: <518963.c4418683171@nixpkgs.nixlore.dev>
In-Reply-To: <518963@nixpkgs.nixlore.dev>
References: <518963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518963#issuecomment-4418683171
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518963`
Commit: [`6674230b249ae8ab0cb25ff3d8b42eca72c3feb3`](https://github.com/NixOS/nixpkgs/commit/6674230b249ae8ab0cb25ff3d8b42eca72c3feb3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6674230b249ae8ab0cb25ff3d8b42eca72c3feb3..pull/518963/head))
Merge: [`e47f63c9a60adb0cb463deba62bd29befa5290ad`](https://github.com/NixOS/nixpkgs/commit/e47f63c9a60adb0cb463deba62bd29befa5290ad)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/25657545998

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- tribler
- tribler.dist

  :white_check_mark: 4 packages built:

- python313Packages.ipv8-rust-tunnels
- python313Packages.ipv8-rust-tunnels.dist
- python314Packages.ipv8-rust-tunnels
- python314Packages.ipv8-rust-tunnels.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- tribler
- tribler.dist

  :white_check_mark: 4 packages built:

- python313Packages.ipv8-rust-tunnels
- python313Packages.ipv8-rust-tunnels.dist
- python314Packages.ipv8-rust-tunnels
- python314Packages.ipv8-rust-tunnels.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.ipv8-rust-tunnels
- python313Packages.ipv8-rust-tunnels.dist
- python314Packages.ipv8-rust-tunnels
- python314Packages.ipv8-rust-tunnels.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.ipv8-rust-tunnels
- python313Packages.ipv8-rust-tunnels.dist
- python314Packages.ipv8-rust-tunnels
- python314Packages.ipv8-rust-tunnels.dist
