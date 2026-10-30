From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscadPackages.bosl2: 2.0.755 -> 2.0.779
Date: Fri, 30 Oct 2026 18:22:10 +0000
Message-ID: <567007.c6530333835@nixpkgs.nixlore.dev>
In-Reply-To: <567007@nixpkgs.nixlore.dev>
References: <567007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567007#issuecomment-6530333835
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 567007`
Commit: [`0e828b95133dc3e05c9a273e3785c2afb1974653`](https://github.com/NixOS/nixpkgs/commit/0e828b95133dc3e05c9a273e3785c2afb1974653) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0e828b95133dc3e05c9a273e3785c2afb1974653..pull/567007/head))
Merge: [`98f7d22778e290adf5da54506f9e3fb9c6f102e5`](https://github.com/NixOS/nixpkgs/commit/98f7d22778e290adf5da54506f9e3fb9c6f102e5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41104104619/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mmjqvndky4dhg5l7z6iminj32vzkmcw7-openscad-package-bosl2-2.0.779
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/09abirasnwcjlcqb94w35mr5cxhjjwxv-openscad-package-bosl2-2.0.779
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yijl3ixv4qc2dn2aavq3hpn41jjbbpg0-openscad-package-bosl2-2.0.779
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- openscadPackages.bosl2

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- openscadPackages.bosl2

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- openscadPackages.bosl2
