From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mt-st: 1.8 -> 1.9
Date: Sat, 14 Nov 2026 22:35:51 +0000
Message-ID: <588319.c6885276471@nixpkgs.nixlore.dev>
In-Reply-To: <588319@nixpkgs.nixlore.dev>
References: <588319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588319#issuecomment-6885276471
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588319`
Commit: [`44c1740df7b67f11eed26ca99bec9fa67bfd52e2`](https://github.com/NixOS/nixpkgs/commit/44c1740df7b67f11eed26ca99bec9fa67bfd52e2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/44c1740df7b67f11eed26ca99bec9fa67bfd52e2..pull/588319/head))
Merge: [`caacb66208ad30509b1e09a77d0b88c7cda97f50`](https://github.com/NixOS/nixpkgs/commit/caacb66208ad30509b1e09a77d0b88c7cda97f50)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43648159813/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3xvf9jgw88c5jpwawqdlibajp0zjan6c-mt-st-1.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ladhcb0aglq4dxsm550v3fgm7w8whfy5-mt-st-1.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mt-st

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mt-st
