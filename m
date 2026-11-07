From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodiPackages.orftvthek: 1.0.3+matrix.1 -> 1.0.4+matrix.1
Date: Sat, 07 Nov 2026 07:08:02 +0000
Message-ID: <584060.c6703735083@nixpkgs.nixlore.dev>
In-Reply-To: <584060@nixpkgs.nixlore.dev>
References: <584060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584060#issuecomment-6703735083
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584060`
Commit: [`41fe78509adb2150920e61e863689b0641700ea9`](https://github.com/NixOS/nixpkgs/commit/41fe78509adb2150920e61e863689b0641700ea9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/41fe78509adb2150920e61e863689b0641700ea9..pull/584060/head))
Merge: [`26a6d871fd553a59d7c535f4309df5bf15d0f3d5`](https://github.com/NixOS/nixpkgs/commit/26a6d871fd553a59d7c535f4309df5bf15d0f3d5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42349814182/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3dlrji2rykf1hdkjkjz69gbr9gvaksck-kodi-orftvthek-1.0.4+matrix.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/496vvh0rlyvhfbh5rlzg83bqxbgajrcy-kodi-orftvthek-1.0.4+matrix.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kodiPackages.orftvthek

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kodiPackages.orftvthek
