From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcdemu: 3.3.0 -> 3.3.1
Date: Sun, 14 Jun 2026 04:37:33 +0000
Message-ID: <531493.c4700707379@nixpkgs.nixlore.dev>
In-Reply-To: <531493@nixpkgs.nixlore.dev>
References: <531493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531493#issuecomment-4700707379
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531493`
Commit: [`038f1c02e07b7ff14f3b173668a9a3876a7dc360`](https://github.com/NixOS/nixpkgs/commit/038f1c02e07b7ff14f3b173668a9a3876a7dc360) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/038f1c02e07b7ff14f3b173668a9a3876a7dc360..pull/531493/head))
Merge: [`4fc0f1f7411e4a8b577f911dbffd3d7c2c1c9f7f`](https://github.com/NixOS/nixpkgs/commit/4fc0f1f7411e4a8b577f911dbffd3d7c2c1c9f7f)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27488340941/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/9m6df454yyxw0xscvf4bgmdvj0qj2n77-gcdemu-3.3.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/6x446a5pn8q4x7vpdxd5n5rma5fkkjs7-gcdemu-3.3.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- gcdemu

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- gcdemu

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
