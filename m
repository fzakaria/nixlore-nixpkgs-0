From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bezier: fix executable stack import error on linux
Date: Tue, 12 May 2026 06:27:42 +0000
Message-ID: <519270.c4427890364@nixpkgs.nixlore.dev>
In-Reply-To: <519270@nixpkgs.nixlore.dev>
References: <519270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519270#issuecomment-4427890364
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519270`
Commit: [`f7807c84448527509a1a64eac6a878f1a91a4c85`](https://github.com/NixOS/nixpkgs/commit/f7807c84448527509a1a64eac6a878f1a91a4c85) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f7807c84448527509a1a64eac6a878f1a91a4c85..pull/519270/head))
Merge: [`91f33e26a51d2c4f2694b96685d6984fa2e9fc97`](https://github.com/NixOS/nixpkgs/commit/91f33e26a51d2c4f2694b96685d6984fa2e9fc97)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/25717262032

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.bezier
- python313Packages.bezier.dist
- python314Packages.bezier
- python314Packages.bezier.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.bezier
- python313Packages.bezier.dist
- python314Packages.bezier
- python314Packages.bezier.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.bezier
- python313Packages.bezier.dist
- python314Packages.bezier
- python314Packages.bezier.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.bezier
- python313Packages.bezier.dist
- python314Packages.bezier
- python314Packages.bezier.dist
