From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-3d-effect: 0.1.4 -> 0.1.5
Date: Mon, 16 Nov 2026 21:55:25 +0000
Message-ID: <588757.c6930557243@nixpkgs.nixlore.dev>
In-Reply-To: <588757@nixpkgs.nixlore.dev>
References: <588757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588757#issuecomment-6930557243
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588757`
Commit: [`99adba118fd68b92561123cdfecb7ffd31f86292`](https://github.com/NixOS/nixpkgs/commit/99adba118fd68b92561123cdfecb7ffd31f86292) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/99adba118fd68b92561123cdfecb7ffd31f86292..pull/588757/head))
Merge: [`8dbdfb1792494d2789738bd2cf687cdc52bb1306`](https://github.com/NixOS/nixpkgs/commit/8dbdfb1792494d2789738bd2cf687cdc52bb1306)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43964487294/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bcgf6jbi73pmixgmpw3ick3v19725ydv-obs-3d-effect-0.1.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m9hj9zd1x0sigb5vdgpfw57dzvjric9f-obs-3d-effect-0.1.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- obs-studio-plugins.obs-3d-effect

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- obs-studio-plugins.obs-3d-effect
