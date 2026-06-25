From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-search-tv: 2.2.7 -> 2.2.8
Date: Thu, 25 Jun 2026 13:05:04 +0000
Message-ID: <535266.c4799543710@nixpkgs.nixlore.dev>
In-Reply-To: <535266@nixpkgs.nixlore.dev>
References: <535266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535266#issuecomment-4799543710
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`620301f`](https://github.com/Defelo/nixpkgs-review-gha/commit/620301f0c7cab80fc75b3bd4ac8e05d5c8e1d561))

Command: `nixpkgs-review pr 535266`
Commit: [`becae306b56b59e1c9c46e699c27e064b2428248`](https://github.com/NixOS/nixpkgs/commit/becae306b56b59e1c9c46e699c27e064b2428248) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/becae306b56b59e1c9c46e699c27e064b2428248..pull/535266/head))
Merge: [`23660880de0af31722623d4f5d5067e2acba3b85`](https://github.com/NixOS/nixpkgs/commit/23660880de0af31722623d4f5d5067e2acba3b85)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28171701806/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/45carrx5pn6a4y1swxwnlkwq918ymhzc-nix-search-tv-2.2.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/00dpdsil3pjhfwiz6kgzbk8khhm8rz40-nix-search-tv-2.2.8
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/i8gkvw4ani39gjvqd02pdnb1040gf7m8-nix-search-tv-2.2.8
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/bl7l6f85046zm13zyjjvw05swbqnglkp-nix-search-tv-2.2.8
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- nix-search-tv

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- nix-search-tv

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- nix-search-tv

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- nix-search-tv
