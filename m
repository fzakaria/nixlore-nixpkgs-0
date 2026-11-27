From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] freqtrade: init at 2026.10, init module
Date: Fri, 27 Nov 2026 05:17:30 +0000
Message-ID: <540082.c7210511390@nixpkgs.nixlore.dev>
In-Reply-To: <540082@nixpkgs.nixlore.dev>
References: <540082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540082#issuecomment-7210511390
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 540082`
Commit: [`cdc278194f5b8d2c9d4bbc91ff608c6672305a0b`](https://github.com/NixOS/nixpkgs/commit/cdc278194f5b8d2c9d4bbc91ff608c6672305a0b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cdc278194f5b8d2c9d4bbc91ff608c6672305a0b..pull/540082/head))
Merge: [`74b6e6a56e2c9a09d06a0e69b2719c46ca290a48`](https://github.com/NixOS/nixpkgs/commit/74b6e6a56e2c9a09d06a0e69b2719c46ca290a48)

Triggered by @n0099 (13030387)
Logs: https://github.com/n0099/nixpkgs-review-gha/actions/runs/45925313447/attempts/1

---
### `x86_64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:x: 3 packages failed to build:

- haskellPackages.xgboost-haskell
- freqtrade
- xgboostWithCuda
:white_check_mark: 22 packages built:

- python313Packages.ast-comments
- python313Packages.ccxt
- python313Packages.datasieve
- python313Packages.pycoingecko
- python313Packages.pgmpy
- python313Packages.flyingsquid
- python313Packages.ta-lib
- python313Packages.xgboost
- python314Packages.ast-comments
- python314Packages.ccxt
- python314Packages.datasieve
- python314Packages.flyingsquid
- python314Packages.pgmpy
- python314Packages.pycoingecko
- python314Packages.stable-baselines3-contrib
- python313Packages.stable-baselines3-contrib
- python314Packages.ta-lib
- python314Packages.xgboost
- ta-lib
- python313Packages.syne-tune
- xgboost
- python314Packages.syne-tune

---
### `aarch64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:x: 2 packages failed to build:

- freqtrade
- xgboostWithCuda
:white_check_mark: 22 packages built:

- python313Packages.ast-comments
- python313Packages.ccxt
- python313Packages.datasieve
- python313Packages.pycoingecko
- python313Packages.pgmpy
- python313Packages.flyingsquid
- python313Packages.ta-lib
- python313Packages.xgboost
- python314Packages.ast-comments
- python314Packages.ccxt
- python314Packages.datasieve
- python314Packages.flyingsquid
- python314Packages.pgmpy
- python314Packages.pycoingecko
- python314Packages.stable-baselines3-contrib
- python313Packages.stable-baselines3-contrib
- python314Packages.ta-lib
- python314Packages.xgboost
- ta-lib
- python314Packages.syne-tune
- xgboost
- python313Packages.syne-tune

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- haskellPackages.xgboost-haskell
:white_check_mark: 18 packages built:

- python313Packages.ast-comments
- python313Packages.ccxt
- python313Packages.datasieve
- python313Packages.flyingsquid
- python313Packages.pgmpy
- python313Packages.pycoingecko
- python313Packages.stable-baselines3-contrib
- python313Packages.xgboost
- python314Packages.ast-comments
- python314Packages.ccxt
- python314Packages.datasieve
- python314Packages.flyingsquid
- python314Packages.pgmpy
- python314Packages.pycoingecko
- python314Packages.stable-baselines3-contrib
- python314Packages.syne-tune
- python314Packages.xgboost
- xgboost
