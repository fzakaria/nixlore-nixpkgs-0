From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-table-extra: 5.1.11 -> 5.1.12
Date: Sat, 20 Jun 2026 15:43:53 +0000
Message-ID: <533611.c4758816246@nixpkgs.nixlore.dev>
In-Reply-To: <533611@nixpkgs.nixlore.dev>
References: <533611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533611#issuecomment-4758816246
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 533611`
Commit: [`f8c4113b72b62a90be87d045bbbe125b0b3774c7`](https://github.com/NixOS/nixpkgs/commit/f8c4113b72b62a90be87d045bbbe125b0b3774c7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f8c4113b72b62a90be87d045bbbe125b0b3774c7..pull/533611/head))
Merge: [`c78a954bae7cae3c2d1e0e1e11fbd33c2d151045`](https://github.com/NixOS/nixpkgs/commit/c78a954bae7cae3c2d1e0e1e11fbd33c2d151045)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27875697282/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/qb27rawyphr950alxdl8faf3ilz5ibhm-fcitx5-table-extra-5.1.12
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/x5dyvqm20vjin5car1kx8r48fs9qywh6-fcitx5-table-extra-5.1.12
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- fcitx5-table-extra

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- fcitx5-table-extra

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
