From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentrack: 2026.1.0-unstable-2026-06-08 -> 2026.1.0-unstable-2026-06-18
Date: Sun, 21 Jun 2026 05:10:30 +0000
Message-ID: <533817.c4760981235@nixpkgs.nixlore.dev>
In-Reply-To: <533817@nixpkgs.nixlore.dev>
References: <533817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533817#issuecomment-4760981235
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 533817`
Commit: [`13e5d6a829ef1280319bcbf2687a9fdfcacf2efa`](https://github.com/NixOS/nixpkgs/commit/13e5d6a829ef1280319bcbf2687a9fdfcacf2efa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/13e5d6a829ef1280319bcbf2687a9fdfcacf2efa..pull/533817/head))
Merge: [`96cca13664b6c87c63417f64ae23fa7268c8c28d`](https://github.com/NixOS/nixpkgs/commit/96cca13664b6c87c63417f64ae23fa7268c8c28d)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27894168825/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/rc04kvnrwxnhn46705zg5p3vm9v6cfs7-opentrack-2026.1.0-unstable-2026-06-18
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/9md64aqsk7l6n6zirpd204m8idpvhshq-opentrack-2026.1.0-unstable-2026-06-18
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- opentrack

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- opentrack

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
