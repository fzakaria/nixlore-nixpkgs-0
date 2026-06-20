From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-chewing: 5.1.11 -> 5.1.12
Date: Sat, 20 Jun 2026 15:41:42 +0000
Message-ID: <533612.c4758806627@nixpkgs.nixlore.dev>
In-Reply-To: <533612@nixpkgs.nixlore.dev>
References: <533612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533612#issuecomment-4758806627
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 533612`
Commit: [`0d75001e316b61120196dd371a4adf7680a20f64`](https://github.com/NixOS/nixpkgs/commit/0d75001e316b61120196dd371a4adf7680a20f64) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0d75001e316b61120196dd371a4adf7680a20f64..pull/533612/head))
Merge: [`ddb4ef9936d9b62d48e14ce6602e1aac35ffd271`](https://github.com/NixOS/nixpkgs/commit/ddb4ef9936d9b62d48e14ce6602e1aac35ffd271)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27875620079/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/nwxca1i8gadix5swaf6zn8i0q8c4vgad-fcitx5-chewing-5.1.12
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/643d6d5z6rw80834j4vkqy9i5g65qjf0-fcitx5-chewing-5.1.12
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- fcitx5-chewing

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- fcitx5-chewing

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
