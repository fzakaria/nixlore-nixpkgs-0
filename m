From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsflash: 5.2.3 -> 5.2.4
Date: Wed, 29 Jul 2026 14:49:11 +0000
Message-ID: <547103.c5119392065@nixpkgs.nixlore.dev>
In-Reply-To: <547103@nixpkgs.nixlore.dev>
References: <547103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547103#issuecomment-5119392065
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 547103`
Commit: [`bb4d3f06ac26c9e13be14dce4c55162738f1e18e`](https://github.com/NixOS/nixpkgs/commit/bb4d3f06ac26c9e13be14dce4c55162738f1e18e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bb4d3f06ac26c9e13be14dce4c55162738f1e18e..pull/547103/head))
Merge: [`67dfa57f8cb7a5c48aec1dd1dd4a6de4921a25ed`](https://github.com/NixOS/nixpkgs/commit/67dfa57f8cb7a5c48aec1dd1dd4a6de4921a25ed)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/30461069204/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/ph9yxmxxmzvv259mhbcbln38rydd5ihl-newsflash-5.2.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/z08fcriln4mm7cn27665nvipfdzl4556-newsflash-5.2.4
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- newsflash

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- newsflash

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
