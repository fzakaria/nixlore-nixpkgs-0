From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotenvx: 1.71.2 -> 1.75.1
Date: Sun, 21 Jun 2026 05:14:01 +0000
Message-ID: <533812.c4760988101@nixpkgs.nixlore.dev>
In-Reply-To: <533812@nixpkgs.nixlore.dev>
References: <533812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533812#issuecomment-4760988101
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 533812`
Commit: [`0dad36bce6500662e7ac1c14608cc035381c3d3d`](https://github.com/NixOS/nixpkgs/commit/0dad36bce6500662e7ac1c14608cc035381c3d3d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0dad36bce6500662e7ac1c14608cc035381c3d3d..pull/533812/head))
Merge: [`e59e06f3d4cf1d42cc06da3d1f6ea5ca05c9b24f`](https://github.com/NixOS/nixpkgs/commit/e59e06f3d4cf1d42cc06da3d1f6ea5ca05c9b24f)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27894280108/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/x60iq7zcq0kn28za4ibsnkidknnvihfp-dotenvx-1.75.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/lxz910kqra5xz38kbh66g8gkr8448kdf-dotenvx-1.75.1
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/wpz5i84v9v6k5qy9i1g25m34g1cnppmx-dotenvx-1.75.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/hk6zrkj61iami2pf3fvp219r9k62q76v-dotenvx-1.75.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- dotenvx

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- dotenvx

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- dotenvx

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- dotenvx
