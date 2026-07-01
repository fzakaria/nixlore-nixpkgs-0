From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gruvbox-plus-icons: 6.4.0 -> 6.5.0
Date: Wed, 01 Jul 2026 22:35:10 +0000
Message-ID: <537575.c4860572795@nixpkgs.nixlore.dev>
In-Reply-To: <537575@nixpkgs.nixlore.dev>
References: <537575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537575#issuecomment-4860572795
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 537575`
Commit: [`8a8fb28f9b369d09d7cd4b19da98801df43fa21a`](https://github.com/NixOS/nixpkgs/commit/8a8fb28f9b369d09d7cd4b19da98801df43fa21a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8a8fb28f9b369d09d7cd4b19da98801df43fa21a..pull/537575/head))
Merge: [`28b806da9d77818a4cbaefab2d0cb4c4bf5f59b4`](https://github.com/NixOS/nixpkgs/commit/28b806da9d77818a4cbaefab2d0cb4c4bf5f59b4)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28551871646/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/63hpy18xnpcf9b6b3kf140mi15wjsp9y-gruvbox-plus-icons-6.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/kqfrl8yhjv9l1pyi5wsgf8zadihv3yia-gruvbox-plus-icons-6.5.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- gruvbox-plus-icons

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- gruvbox-plus-icons

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
