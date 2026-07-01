From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] air-formatter: add shell completions
Date: Wed, 01 Jul 2026 23:03:10 +0000
Message-ID: <537602.c4860716724@nixpkgs.nixlore.dev>
In-Reply-To: <537602@nixpkgs.nixlore.dev>
References: <537602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537602#issuecomment-4860716724
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 537602`
Commit: [`c6914f42d8400b68e24c9bdadc7d6c9dfe94d441`](https://github.com/NixOS/nixpkgs/commit/c6914f42d8400b68e24c9bdadc7d6c9dfe94d441) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c6914f42d8400b68e24c9bdadc7d6c9dfe94d441..pull/537602/head))
Merge: [`a67b94b7ea652bae93c8838bc0dc108bb3765e08`](https://github.com/NixOS/nixpkgs/commit/a67b94b7ea652bae93c8838bc0dc108bb3765e08)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28552778387/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/d77wh4ga1c4zv9w9p9k5bhmc9rwcxbac-air-formatter-0.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/1nmb7bif2d9r3iyd2psb4fxh0bm1diz0-air-formatter-0.10.0
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/vnacpxvxlww01mfr8a43s24r0j5rya6b-air-formatter-0.10.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/4wy77w73v6j3h9ilja0z49dlfb9y4fv6-air-formatter-0.10.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- air-formatter

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- air-formatter

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- air-formatter

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- air-formatter
