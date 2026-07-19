From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: 18.13.1 -> 18.15.1
Date: Sun, 19 Jul 2026 04:07:36 +0000
Message-ID: <543398.c5014183926@nixpkgs.nixlore.dev>
In-Reply-To: <543398@nixpkgs.nixlore.dev>
References: <543398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543398#issuecomment-5014183926
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bc6c4d6`](https://github.com/Defelo/nixpkgs-review-gha/commit/bc6c4d673419aee6052eae07601568886ef8ce86))

Command: `nixpkgs-review pr 543398`
Commit: [`83f439aa801e67aa59b0627ac51468f0e69880cf`](https://github.com/NixOS/nixpkgs/commit/83f439aa801e67aa59b0627ac51468f0e69880cf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/83f439aa801e67aa59b0627ac51468f0e69880cf..pull/543398/head))
Merge: [`464fc7f5a5e6c4440aed3765add4637a209a45b3`](https://github.com/NixOS/nixpkgs/commit/464fc7f5a5e6c4440aed3765add4637a209a45b3)

Triggered by @pineapplehunter (8869894)
Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/29671975686/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/qnh83djl8pm2rlsgqx16pyvwash6gz20-super-productivity-18.15.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/hwz6z6h01j3g0qmdwzdl7av22spnlnsm-super-productivity-18.15.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/h6dil7qd7bbjyhlpbap7gr2psgni5yra-super-productivity-18.15.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- super-productivity

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- super-productivity

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- super-productivity
