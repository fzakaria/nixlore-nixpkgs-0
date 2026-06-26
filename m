From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovito: 3.15.4 -> 3.15.5
Date: Fri, 26 Jun 2026 05:03:51 +0000
Message-ID: <535470.c4806516590@nixpkgs.nixlore.dev>
In-Reply-To: <535470@nixpkgs.nixlore.dev>
References: <535470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535470#issuecomment-4806516590
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`620301f`](https://github.com/Defelo/nixpkgs-review-gha/commit/620301f0c7cab80fc75b3bd4ac8e05d5c8e1d561))

Command: `nixpkgs-review pr 535470`
Commit: [`2faacc8a14553383e50c8b0067a654964f4d1331`](https://github.com/NixOS/nixpkgs/commit/2faacc8a14553383e50c8b0067a654964f4d1331) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2faacc8a14553383e50c8b0067a654964f4d1331..pull/535470/head))
Merge: [`77d80f92ad5a9abeadfbec50ab44d1b2b446efdd`](https://github.com/NixOS/nixpkgs/commit/77d80f92ad5a9abeadfbec50ab44d1b2b446efdd)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28217267741/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/0467j9gc4k388isanaqzfddsghr8hw8a-ovito-3.15.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/ddj8n1g9a5yzzpnycc0pgy40jqr9mdf0-ovito-3.15.5
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- ovito

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- ovito

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
