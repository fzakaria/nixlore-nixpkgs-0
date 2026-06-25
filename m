From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spirit: 0.14.0 -> 0.15.1
Date: Thu, 25 Jun 2026 13:09:16 +0000
Message-ID: <535265.c4799590940@nixpkgs.nixlore.dev>
In-Reply-To: <535265@nixpkgs.nixlore.dev>
References: <535265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535265#issuecomment-4799590940
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`620301f`](https://github.com/Defelo/nixpkgs-review-gha/commit/620301f0c7cab80fc75b3bd4ac8e05d5c8e1d561))

Command: `nixpkgs-review pr 535265`
Commit: [`63a63f3aec71a97d2cbee13462bcc5da3e33b71a`](https://github.com/NixOS/nixpkgs/commit/63a63f3aec71a97d2cbee13462bcc5da3e33b71a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/63a63f3aec71a97d2cbee13462bcc5da3e33b71a..pull/535265/head))
Merge: [`87fe009173c39f01b81d341832635cf1c529c486`](https://github.com/NixOS/nixpkgs/commit/87fe009173c39f01b81d341832635cf1c529c486)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28171869696/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/qi6jbv7ypma2s39bz5s096hgj7ifjfc8-spirit-0.15.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/0nyzc98c84bycgy3ffndbf0fy5ijy9xy-spirit-0.15.1
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/qscydi41yv91bl5y2k17bdxkrfblx100-spirit-0.15.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/lkirwi29v5ylnalmj29qb9yayaqvqzxs-spirit-0.15.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- spirit

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- spirit

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- spirit

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- spirit
