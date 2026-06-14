From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpstan: 2.2.1 -> 2.2.2
Date: Sun, 14 Jun 2026 09:15:28 +0000
Message-ID: <531576.c4701300603@nixpkgs.nixlore.dev>
In-Reply-To: <531576@nixpkgs.nixlore.dev>
References: <531576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531576#issuecomment-4701300603
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531576`
Commit: [`037bb4c59f3f83248b311cbac94d32a35b2d584a`](https://github.com/NixOS/nixpkgs/commit/037bb4c59f3f83248b311cbac94d32a35b2d584a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/037bb4c59f3f83248b311cbac94d32a35b2d584a..pull/531576/head))
Merge: [`5b337e5a5957e6d63f7d97d256209cc2420f4d9f`](https://github.com/NixOS/nixpkgs/commit/5b337e5a5957e6d63f7d97d256209cc2420f4d9f)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27494218988/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/24rsqzavkhnz0wb17i9rdyiri42imi5w-phpstan-2.2.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/ywwr601lh592jklw0fd228fzs0292jsx-phpstan-2.2.2
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/lppprd4s89y8gnxgsf92a804qk3nxs2q-phpstan-2.2.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/mm6yggkdbvmyikmbcs21qrq8gxddykzs-phpstan-2.2.2
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- phpstan

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- phpstan

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- phpstan

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- phpstan
