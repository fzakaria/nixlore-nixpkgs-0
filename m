From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bezier: fix executable stack import error on linux
Date: Tue, 12 May 2026 06:48:17 +0000
Message-ID: <519270.c4428007673@nixpkgs.nixlore.dev>
In-Reply-To: <519270@nixpkgs.nixlore.dev>
References: <519270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519270#issuecomment-4428007673
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519270`
Commit: [`ac828aaf0fefb95efa879bcf5fec0964657a5641`](https://github.com/NixOS/nixpkgs/commit/ac828aaf0fefb95efa879bcf5fec0964657a5641) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ac828aaf0fefb95efa879bcf5fec0964657a5641..pull/519270/head))
Merge: [`d0e2e525aaaa7512d8bf0b0054435c33ac7a89f5`](https://github.com/NixOS/nixpkgs/commit/d0e2e525aaaa7512d8bf0b0054435c33ac7a89f5)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/25718024078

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
