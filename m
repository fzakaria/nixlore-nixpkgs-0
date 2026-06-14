From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault-bin: 2.0.0 -> 2.0.3
Date: Sun, 14 Jun 2026 13:58:19 +0000
Message-ID: <531659.c4701966082@nixpkgs.nixlore.dev>
In-Reply-To: <531659@nixpkgs.nixlore.dev>
References: <531659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531659#issuecomment-4701966082
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531659`
Commit: [`3ebaa64c8136e0fbbeb57eac9fba23cfc4eacf0c`](https://github.com/NixOS/nixpkgs/commit/3ebaa64c8136e0fbbeb57eac9fba23cfc4eacf0c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3ebaa64c8136e0fbbeb57eac9fba23cfc4eacf0c..pull/531659/head))
Merge: [`a2f87752e7952b1e6df602be54509422935ffad4`](https://github.com/NixOS/nixpkgs/commit/a2f87752e7952b1e6df602be54509422935ffad4)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27500967825/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/ywd4n8vv9r09b6fsk2mpnw4pifbhsq1p-vault-bin-2.0.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/r0ypgz2n58sb7y7sgm12raj7fqng72bd-vault-bin-2.0.2
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/m90ymcz8669mh0c8dcqjjrk94dy1c62r-vault-bin-2.0.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/5fdlj3n69fmdljmwmwpg4i721842yys1-vault-bin-2.0.2
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- vault-bin

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- vault-bin

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- vault-bin

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- vault-bin
