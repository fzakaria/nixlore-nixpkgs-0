From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-whiteboard-server: 2.1.0 -> 2.1.2
Date: Fri, 30 Oct 2026 05:53:44 +0000
Message-ID: <580548.c6516044297@nixpkgs.nixlore.dev>
In-Reply-To: <580548@nixpkgs.nixlore.dev>
References: <580548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580548#issuecomment-6516044297
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580548`
Commit: [`eb78b856e6e314402f253383d492f96a175dff0b`](https://github.com/NixOS/nixpkgs/commit/eb78b856e6e314402f253383d492f96a175dff0b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eb78b856e6e314402f253383d492f96a175dff0b..pull/580548/head))
Merge: [`756b46e397e1222e3ae38dc928ff3d0098daefed`](https://github.com/NixOS/nixpkgs/commit/756b46e397e1222e3ae38dc928ff3d0098daefed)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41009844314/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/13f64bi40n14jf1b8c3z0p08kz61maax-nextcloud-whiteboard-server-2.1.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w7fa0ywl2fb00dxq0gx2yx5kg2i0ziig-nextcloud-whiteboard-server-2.1.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/arkjjyalzkdnsi30159ava6gmijsb6x4-nextcloud-whiteboard-server-2.1.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nextcloud-whiteboard-server

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nextcloud-whiteboard-server

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nextcloud-whiteboard-server
