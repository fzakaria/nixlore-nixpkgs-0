From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-lovelace-modules.material-you-utilities: 2.1.27 -> 2.1.28
Date: Fri, 06 Nov 2026 02:45:47 +0000
Message-ID: <583426.c6675467256@nixpkgs.nixlore.dev>
In-Reply-To: <583426@nixpkgs.nixlore.dev>
References: <583426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583426#issuecomment-6675467256
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583426`
Commit: [`5bfabb9986ca734c9c1b7c8fb30f0cd999b59191`](https://github.com/NixOS/nixpkgs/commit/5bfabb9986ca734c9c1b7c8fb30f0cd999b59191) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5bfabb9986ca734c9c1b7c8fb30f0cd999b59191..pull/583426/head))
Merge: [`4793e50163c45178ea389dd4459ec84f8178b3c1`](https://github.com/NixOS/nixpkgs/commit/4793e50163c45178ea389dd4459ec84f8178b3c1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42151879451/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3f10ic2scq6qb33la19mqf67dbcljwg2-material-you-utilities-2.1.28
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j6c5p4xraxy1ym669hn3y1mp3s7navnb-material-you-utilities-2.1.28
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vpi3bym588j2597yf5bvn1yas1qb8cdh-material-you-utilities-2.1.28
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-lovelace-modules.material-you-utilities

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-lovelace-modules.material-you-utilities

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- home-assistant-custom-lovelace-modules.material-you-utilities
