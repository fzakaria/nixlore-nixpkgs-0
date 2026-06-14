From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jfrog-cli: 2.107.0 -> 2.108.0
Date: Sun, 14 Jun 2026 11:11:47 +0000
Message-ID: <531606.c4701562530@nixpkgs.nixlore.dev>
In-Reply-To: <531606@nixpkgs.nixlore.dev>
References: <531606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531606#issuecomment-4701562530
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531606`
Commit: [`086bc16bbf8da4e935d005b5fc1e47aeb8fe2079`](https://github.com/NixOS/nixpkgs/commit/086bc16bbf8da4e935d005b5fc1e47aeb8fe2079) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/086bc16bbf8da4e935d005b5fc1e47aeb8fe2079..pull/531606/head))
Merge: [`4206dbc219510001602b3a0e8716700fdb205f31`](https://github.com/NixOS/nixpkgs/commit/4206dbc219510001602b3a0e8716700fdb205f31)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27496642369/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/47arxjgs3vc6pmy66bfha7knzmj31hvx-jfrog-cli-2.108.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/y7pgj5np24lnj7l9xwavrfq9pjd9305g-jfrog-cli-2.108.0
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/fqb13vswbvq2n2bs48fx023bzkwsgp3z-jfrog-cli-2.108.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/mz2y0qp1k1nhr3d5746z3zhqrzfs4cvj-jfrog-cli-2.108.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- jfrog-cli

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- jfrog-cli

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- jfrog-cli

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- jfrog-cli
