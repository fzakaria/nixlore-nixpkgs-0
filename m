From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halo: 2.27.0 -> 2.27.1
Date: Fri, 30 Oct 2026 06:20:18 +0000
Message-ID: <579164.c6516393676@nixpkgs.nixlore.dev>
In-Reply-To: <579164@nixpkgs.nixlore.dev>
References: <579164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579164#issuecomment-6516393676
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579164`
Commit: [`5f064e8ad590a9dcb2a0d54b4e1d4533811e6362`](https://github.com/NixOS/nixpkgs/commit/5f064e8ad590a9dcb2a0d54b4e1d4533811e6362) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5f064e8ad590a9dcb2a0d54b4e1d4533811e6362..pull/579164/head))
Merge: [`8c5a768acf97e5e030e2ae1f19b707885c4308d1`](https://github.com/NixOS/nixpkgs/commit/8c5a768acf97e5e030e2ae1f19b707885c4308d1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41013281828/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k5jrljqpr2fh6f54vk2v8qbl0zdsxph2-halo-2.27.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ich7m9dvz287gkwa5rms8wzckmwc2ilj-halo-2.27.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- halo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- halo
