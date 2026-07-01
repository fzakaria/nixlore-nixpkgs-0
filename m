From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ft2-clone: 2.19 -> 2.20
Date: Wed, 01 Jul 2026 23:06:25 +0000
Message-ID: <537606.c4860733409@nixpkgs.nixlore.dev>
In-Reply-To: <537606@nixpkgs.nixlore.dev>
References: <537606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537606#issuecomment-4860733409
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 537606`
Commit: [`6e3e19c92f3c24ee83083586ea1542a456a8110c`](https://github.com/NixOS/nixpkgs/commit/6e3e19c92f3c24ee83083586ea1542a456a8110c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6e3e19c92f3c24ee83083586ea1542a456a8110c..pull/537606/head))
Merge: [`b81fc43080ec9eb66a11be1236172fd685bbecc0`](https://github.com/NixOS/nixpkgs/commit/b81fc43080ec9eb66a11be1236172fd685bbecc0)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28552931926/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/1nv4hwi3hnkzjh6i3wzsxvhkn9k6df1x-ft2-clone-2.20
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/5115cskhwl820j69v86yd2haskwlycap-ft2-clone-2.20
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/8aa685m8dp2hpl91p3jch6pz6bvarpgy-ft2-clone-2.20
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/v975f0mmfqglqp4w17q4l2z7kirga4a2-ft2-clone-2.20
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- ft2-clone

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- ft2-clone

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- ft2-clone

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- ft2-clone
