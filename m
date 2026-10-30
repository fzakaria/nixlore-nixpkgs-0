From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knobkraft-orm: 2.7.2 -> 2.10.2
Date: Fri, 30 Oct 2026 18:14:52 +0000
Message-ID: <493880.c6530172091@nixpkgs.nixlore.dev>
In-Reply-To: <493880@nixpkgs.nixlore.dev>
References: <493880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493880#issuecomment-6530172091
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 493880`
Commit: [`3464f741d0f52835a956d31c82bca0d3d6cd594c`](https://github.com/NixOS/nixpkgs/commit/3464f741d0f52835a956d31c82bca0d3d6cd594c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3464f741d0f52835a956d31c82bca0d3d6cd594c..pull/493880/head))
Merge: [`a5710eaff0168c5f5e1fe5b5b73834ef221a1f8d`](https://github.com/NixOS/nixpkgs/commit/a5710eaff0168c5f5e1fe5b5b73834ef221a1f8d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41102462922/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ybnn5jbx64fqry7ppbmnq9jk3hhjk223-KnobKraft-orm-2.10.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bprxrh4bqnzyv5456s0y74z0rgcfv56h-KnobKraft-orm-2.10.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- knobkraft-orm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- knobkraft-orm
