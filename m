From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] freqtrade: init at 2026.10, init module
Date: Sat, 28 Nov 2026 01:30:10 +0000
Message-ID: <540082.c7231710092@nixpkgs.nixlore.dev>
In-Reply-To: <540082@nixpkgs.nixlore.dev>
References: <540082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540082#issuecomment-7231710092
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 540082`
Commit: [`64f40d1fcc58bad49494c596774f9d30940a85ea`](https://github.com/NixOS/nixpkgs/commit/64f40d1fcc58bad49494c596774f9d30940a85ea) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/64f40d1fcc58bad49494c596774f9d30940a85ea..pull/540082/head))
Merge: [`efaa7e810103a82c425c7bfebeb43960d6be93d3`](https://github.com/NixOS/nixpkgs/commit/efaa7e810103a82c425c7bfebeb43960d6be93d3)

Triggered by @n0099 (13030387)
Logs: https://github.com/n0099/nixpkgs-review-gha/actions/runs/46090203255/attempts/1

---
### `x86_64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:x: 2 packages failed to build:

- haskellPackages.xgboost-haskell
- xgboostWithCuda
:white_check_mark: 23 packages built:

- python313Packages.ast-comments
- freqtrade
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
### `aarch64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:x: 1 package failed to build:

- xgboostWithCuda
:white_check_mark: 23 packages built:

- python313Packages.ast-comments
- python313Packages.ccxt
- freqtrade
- python313Packages.pgmpy
- python313Packages.datasieve
- python313Packages.flyingsquid
- python313Packages.pycoingecko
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
