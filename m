From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mirrord: 3.219.0 -> 3.223.0
Date: Sat, 27 Jun 2026 15:17:41 +0000
Message-ID: <536034.c4818721509@nixpkgs.nixlore.dev>
In-Reply-To: <536034@nixpkgs.nixlore.dev>
References: <536034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536034#issuecomment-4818721509
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 536034`
Commit: [`c14a0824b882bfa0167be2b8994ca20e2ff2efb5`](https://github.com/NixOS/nixpkgs/commit/c14a0824b882bfa0167be2b8994ca20e2ff2efb5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c14a0824b882bfa0167be2b8994ca20e2ff2efb5..pull/536034/head))
Merge: [`a795394f081b7d9f096f4219dea4260e5e634705`](https://github.com/NixOS/nixpkgs/commit/a795394f081b7d9f096f4219dea4260e5e634705)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28293100899/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/xyqrrldxhbrzmqnq2qd01g2ac6i8rjw5-mirrord-3.223.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/430x9qyf1ccxdjiyvfw01ip8kma7jwr2-mirrord-3.223.0
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/jlhm819yrdl3j8f5dsjcyf0d1d68sv6r-mirrord-3.223.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/2ii5qgljzx21ncrz095k7ahi3pxrwhah-mirrord-3.223.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- mirrord

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- mirrord

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- mirrord

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- mirrord
