From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] freqtrade: init at 2026.10, init module
Date: Sat, 11 Jul 2026 12:47:00 +0000
Message-ID: <540082.c4946011352@nixpkgs.nixlore.dev>
In-Reply-To: <540082@nixpkgs.nixlore.dev>
References: <540082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540082#issuecomment-4946011352
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 540082`
Commit: [`e6df8151ffadad2b35637ec5e276e9b70c405501`](https://github.com/NixOS/nixpkgs/commit/e6df8151ffadad2b35637ec5e276e9b70c405501) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e6df8151ffadad2b35637ec5e276e9b70c405501..pull/540082/head))
Merge: [`91c16988c4768adf20b8dfce01133b061741780b`](https://github.com/NixOS/nixpkgs/commit/91c16988c4768adf20b8dfce01133b061741780b)

Triggered by @n0099 (13030387)
Logs: https://github.com/n0099/nixpkgs-review-gha/actions/runs/29150440684/attempts/1

---
### `x86_64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:x: 2 packages failed to build:

- haskellPackages.xgboost-haskell
- python313Packages.syne-tune
:white_check_mark: 20 packages built:

- freqtrade
- python313Packages.ast-comments
- python313Packages.ccxt
- python313Packages.datasieve
- python313Packages.flyingsquid
- python313Packages.pgmpy
- python313Packages.pycoingecko
- python313Packages.sb3-contrib
- python313Packages.ta-lib
- python313Packages.xgboost
- python314Packages.ast-comments
- python314Packages.ccxt
- python314Packages.datasieve
- python314Packages.flyingsquid
- python314Packages.pgmpy
- python314Packages.pycoingecko
- python314Packages.ta-lib
- python314Packages.xgboost
- xgboost
- xgboostWithCuda

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 8 packages failed to build:

- haskellPackages.xgboost-haskell
- python313Packages.flyingsquid
- python313Packages.pgmpy
- python313Packages.xgboost
- python314Packages.flyingsquid
- python314Packages.pgmpy
- python314Packages.xgboost
- xgboost
:white_check_mark: 10 packages built:

- python313Packages.ast-comments
- python313Packages.ccxt
- python313Packages.datasieve
- python313Packages.pycoingecko
- python313Packages.sb3-contrib
- python314Packages.ast-comments
- python314Packages.ccxt
- python314Packages.datasieve
- python314Packages.pycoingecko
- python314Packages.sb3-contrib
