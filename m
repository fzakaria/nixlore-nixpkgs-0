From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p2pool: 4.14 -> 4.16
Date: Sun, 14 Jun 2026 09:10:45 +0000
Message-ID: <531577.c4701289079@nixpkgs.nixlore.dev>
In-Reply-To: <531577@nixpkgs.nixlore.dev>
References: <531577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531577#issuecomment-4701289079
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531577`
Commit: [`e3c43ff8b8e26a0f0f9121fcb899aa57407b7f6a`](https://github.com/NixOS/nixpkgs/commit/e3c43ff8b8e26a0f0f9121fcb899aa57407b7f6a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e3c43ff8b8e26a0f0f9121fcb899aa57407b7f6a..pull/531577/head))
Merge: [`1f0f4d87d77b8d9e5bf49fe127e28bc91269bcb2`](https://github.com/NixOS/nixpkgs/commit/1f0f4d87d77b8d9e5bf49fe127e28bc91269bcb2)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27493469101/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/rc3m92yxprax85qis5dk1rbfcwbzkwcz-p2pool-4.16
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/gvl6q83ybpzxp1sw7pxa24a1383i3k02-p2pool-4.16
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- p2pool

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- p2pool

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
