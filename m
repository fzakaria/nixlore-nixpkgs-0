From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enzyme: 0.0.264 -> 0.0.267
Date: Sun, 14 Jun 2026 02:35:21 +0000
Message-ID: <531523.c4700476753@nixpkgs.nixlore.dev>
In-Reply-To: <531523@nixpkgs.nixlore.dev>
References: <531523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531523#issuecomment-4700476753
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531523`
Commit: [`e0b31040612b37a847766196562cf5718a00d913`](https://github.com/NixOS/nixpkgs/commit/e0b31040612b37a847766196562cf5718a00d913) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e0b31040612b37a847766196562cf5718a00d913..pull/531523/head))
Merge: [`9ca5cd113871a52cbc517b9fd7f2a2c00acf290f`](https://github.com/NixOS/nixpkgs/commit/9ca5cd113871a52cbc517b9fd7f2a2c00acf290f)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27485683018/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/1vkh85gax7bhx390xydm2ysk5gv36cwd-enzyme-0.0.267
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/j1daakb8892znf162v0p0b5cgcmjq6lz-enzyme-0.0.267
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/pflkm704ivdrjblfrmcddjhxbj9ngvaz-enzyme-0.0.267
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/rm7cab55j8zrjicbgnzs670xxyz2qq1f-enzyme-0.0.267
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- enzyme

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- enzyme

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- enzyme

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- enzyme
