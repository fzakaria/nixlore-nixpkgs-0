From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] velocity: 4.2.1-unstable-2026-10-07 -> 4.3.2-unstable-2026-10-28
Date: Fri, 30 Oct 2026 05:32:23 +0000
Message-ID: <580215.c6515776346@nixpkgs.nixlore.dev>
In-Reply-To: <580215@nixpkgs.nixlore.dev>
References: <580215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580215#issuecomment-6515776346
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580215`
Commit: [`3115b97a9987e8e97cbb14f38f0d980c1de0710b`](https://github.com/NixOS/nixpkgs/commit/3115b97a9987e8e97cbb14f38f0d980c1de0710b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3115b97a9987e8e97cbb14f38f0d980c1de0710b..pull/580215/head))
Merge: [`c061164a8b796c5803e74a908f6a0ec64a8719ee`](https://github.com/NixOS/nixpkgs/commit/c061164a8b796c5803e74a908f6a0ec64a8719ee)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41008613669/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0l5lard93irks727iywibyn2vgfk7hlc-velocity-4.3.2-unstable-2026-10-28
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3j00p9r6q73vrz2j6krb8ldwzf6w7wk5-velocity-4.3.2-unstable-2026-10-28
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- velocity

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- velocity
