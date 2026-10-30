From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.tibber_local: 2026.10.4 -> 2026.10.7
Date: Fri, 30 Oct 2026 06:29:07 +0000
Message-ID: <578769.c6516513639@nixpkgs.nixlore.dev>
In-Reply-To: <578769@nixpkgs.nixlore.dev>
References: <578769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578769#issuecomment-6516513639
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 578769`
Commit: [`cdc119164b68050777996485b84234ed88282214`](https://github.com/NixOS/nixpkgs/commit/cdc119164b68050777996485b84234ed88282214) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cdc119164b68050777996485b84234ed88282214..pull/578769/head))
Merge: [`39c4925869991ca8da917fa41dcb37ed6350d1f0`](https://github.com/NixOS/nixpkgs/commit/39c4925869991ca8da917fa41dcb37ed6350d1f0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41014149226/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bfk2ngf1fnnihynhcmh6a3wr5dd8hyxn-python3.14-marq24-tibber_local-2026.10.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/klvaakr1bw9hv32dl4xqvf5zf3hmygl3-python3.14-marq24-tibber_local-2026.10.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-components.tibber_local

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-components.tibber_local
