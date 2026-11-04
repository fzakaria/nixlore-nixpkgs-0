From: "MCSeekeri" <MCSeekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packwiz: 0-unstable-2026-02-18 -> 0-unstable-2026-10-14
Date: Wed, 04 Nov 2026 00:32:04 +0000
Message-ID: <582918.c6619165698@nixpkgs.nixlore.dev>
In-Reply-To: <582918@nixpkgs.nixlore.dev>
References: <582918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582918#issuecomment-6619165698
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 582918`
Commit: [`1a148468993b6d68d439a3d65fe6a002d5f912e6`](https://github.com/NixOS/nixpkgs/commit/1a148468993b6d68d439a3d65fe6a002d5f912e6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1a148468993b6d68d439a3d65fe6a002d5f912e6..pull/582918/head))
Merge: [`b09f0e40b0fcbfed5b4dc3d9e74b3d49130e098a`](https://github.com/NixOS/nixpkgs/commit/b09f0e40b0fcbfed5b4dc3d9e74b3d49130e098a)

Logs: https://github.com/MCSeekeri/nixpkgs-review-gha/actions/runs/41746654069/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://naomi.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    naomi.cachix.org-1:hxey2ZitN/9pXiP9hPiZfCI+jzd4jJiaTzJQZIfaj9o=
  ' \
  /nix/store/dl3jcxpwdq8cghz57jzpr5681xfdfqwz-packwiz-0-unstable-2026-10-14
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://naomi.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    naomi.cachix.org-1:hxey2ZitN/9pXiP9hPiZfCI+jzd4jJiaTzJQZIfaj9o=
  ' \
  /nix/store/fbl2pacld0jy3cpkqmamvk197hyqclbz-packwiz-0-unstable-2026-10-14
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://naomi.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    naomi.cachix.org-1:hxey2ZitN/9pXiP9hPiZfCI+jzd4jJiaTzJQZIfaj9o=
  ' \
  /nix/store/jagb4jkbgcckawg71wxl74mi8cp9z9ir-packwiz-0-unstable-2026-10-14
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- packwiz

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- packwiz

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- packwiz
