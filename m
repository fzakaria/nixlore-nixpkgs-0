From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostfolio: 3.3.0 -> 3.10.0
Date: Sun, 14 Jun 2026 03:12:33 +0000
Message-ID: <531518.c4700546776@nixpkgs.nixlore.dev>
In-Reply-To: <531518@nixpkgs.nixlore.dev>
References: <531518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531518#issuecomment-4700546776
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531518`
Commit: [`9e01cbf312774b2952f33afa29b77fc88fb61fdd`](https://github.com/NixOS/nixpkgs/commit/9e01cbf312774b2952f33afa29b77fc88fb61fdd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9e01cbf312774b2952f33afa29b77fc88fb61fdd..pull/531518/head))
Merge: [`5aac7e1aac29bdbf65edc3b962d3c09e774eeb36`](https://github.com/NixOS/nixpkgs/commit/5aac7e1aac29bdbf65edc3b962d3c09e774eeb36)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27486534268/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/zlfiflx7rwragqwhw9hd419dxr63w93v-ghostfolio-3.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/2x4zjais4bhcrjb57j3la3c1brhzwgm6-ghostfolio-3.10.0
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/mb92kyj8nbgc0nqw4zfjbkdyjxsrwprn-ghostfolio-3.10.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/1q34jrnbh0ykbzv7va4yxzv5504xrv38-ghostfolio-3.10.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- ghostfolio

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- ghostfolio

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- ghostfolio

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- ghostfolio
