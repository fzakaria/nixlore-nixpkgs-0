From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: 33.0.5 -> 34.0.0-rc1
Date: Sun, 21 Jun 2026 11:58:48 +0000
Message-ID: <533887.c4761871955@nixpkgs.nixlore.dev>
In-Reply-To: <533887@nixpkgs.nixlore.dev>
References: <533887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533887#issuecomment-4761871955
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 533887`
Commit: [`e13f0e3594934f6c50917a7de947394f2efbd8aa`](https://github.com/NixOS/nixpkgs/commit/e13f0e3594934f6c50917a7de947394f2efbd8aa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e13f0e3594934f6c50917a7de947394f2efbd8aa..pull/533887/head))
Merge: [`c2fbc32a3ea89cbb3e5f3b17be28ba3912bce6b1`](https://github.com/NixOS/nixpkgs/commit/c2fbc32a3ea89cbb3e5f3b17be28ba3912bce6b1)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27903304328/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/5mxd91dx1zfdlkjdsnzbjjd7xabmaj0r-nextcloud-client-34.0.0-rc1 \
  /nix/store/az1impczmcklvxsqry88jq3rhr6j35lr-nextcloud-client-34.0.0-rc1-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/glgdmwzny3y6jff3qqg41nlv0ms4vgzv-nextcloud-client-34.0.0-rc1 \
  /nix/store/5i03m0xf00grh06mig214dvinxavz50k-nextcloud-client-34.0.0-rc1-dev
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- nextcloud-client

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- nextcloud-client

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
