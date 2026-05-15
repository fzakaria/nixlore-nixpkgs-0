From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aiorpcx: fix tests on python 3.14
Date: Fri, 15 May 2026 17:15:43 +0000
Message-ID: <519282.c4461789041@nixpkgs.nixlore.dev>
In-Reply-To: <519282@nixpkgs.nixlore.dev>
References: <519282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519282#issuecomment-4461789041
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#519282](https://github.com/NixOS/nixpkgs/pull/519282)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519282`
Commit: [`8486ce0d34a4f19752837ae08ae2debfdb76bfd6`](https://github.com/NixOS/nixpkgs/commit/8486ce0d34a4f19752837ae08ae2debfdb76bfd6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8486ce0d34a4f19752837ae08ae2debfdb76bfd6..pull/519282/head))
Merge: [`62e29a565d8ddabccec82357fa2dad6384da0c9f`](https://github.com/NixOS/nixpkgs/commit/62e29a565d8ddabccec82357fa2dad6384da0c9f)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/25929460316

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- electrum-grs
- electrum-grs.dist
- electrum-ltc
- electrum-ltc.dist

  :white_check_mark: 13 packages built:

- blockstream-electrs
- charge-lnd
- charge-lnd.dist
- electrum
- electrum.dist
- python313Packages.aiorpcx
- python313Packages.aiorpcx.dist
- python313Packages.electrum-aionostr
- python313Packages.electrum-aionostr.dist
- python314Packages.aiorpcx
- python314Packages.aiorpcx.dist
- python314Packages.electrum-aionostr
- python314Packages.electrum-aionostr.dist

---
### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- electrum-grs
- electrum-grs.dist
- electrum-ltc
- electrum-ltc.dist

  :white_check_mark: 12 packages built:

- charge-lnd
- charge-lnd.dist
- electrum
- electrum.dist
- python313Packages.aiorpcx
- python313Packages.aiorpcx.dist
- python313Packages.electrum-aionostr
- python313Packages.electrum-aionostr.dist
- python314Packages.aiorpcx
- python314Packages.aiorpcx.dist
- python314Packages.electrum-aionostr
- python314Packages.electrum-aionostr.dist

---
### `x86_64-darwin` (sandbox = false)

  :fast_forward: 4 packages marked as broken and skipped:

- electrum-grs
- electrum-grs.dist
- electrum-ltc
- electrum-ltc.dist

  :x: 2 packages failed to build:

- electrum
- electrum.dist

  :white_check_mark: 10 packages built:

- charge-lnd
- charge-lnd.dist
- python313Packages.aiorpcx
- python313Packages.aiorpcx.dist
- python313Packages.electrum-aionostr
- python313Packages.electrum-aionostr.dist
- python314Packages.aiorpcx
- python314Packages.aiorpcx.dist
- python314Packages.electrum-aionostr
- python314Packages.electrum-aionostr.dist

---
### `aarch64-darwin` (sandbox = false)

  :fast_forward: 4 packages marked as broken and skipped:

- electrum-grs
- electrum-grs.dist
- electrum-ltc
- electrum-ltc.dist

  :x: 2 packages failed to build:

- electrum
- electrum.dist

  :white_check_mark: 10 packages built:

- charge-lnd
- charge-lnd.dist
- python313Packages.aiorpcx
- python313Packages.aiorpcx.dist
- python313Packages.electrum-aionostr
- python313Packages.electrum-aionostr.dist
- python314Packages.aiorpcx
- python314Packages.aiorpcx.dist
- python314Packages.electrum-aionostr
- python314Packages.electrum-aionostr.dist
