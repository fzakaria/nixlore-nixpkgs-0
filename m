From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seconlay: 0-unstable-2026-10-22 -> 0-unstable-2026-11-05
Date: Sat, 07 Nov 2026 07:17:22 +0000
Message-ID: <583973.c6703822506@nixpkgs.nixlore.dev>
In-Reply-To: <583973@nixpkgs.nixlore.dev>
References: <583973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583973#issuecomment-6703822506
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 583973`
Commit: [`ebbe6ea3d0848562ab1d5c06c5811bd5c98f6aba`](https://github.com/NixOS/nixpkgs/commit/ebbe6ea3d0848562ab1d5c06c5811bd5c98f6aba) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ebbe6ea3d0848562ab1d5c06c5811bd5c98f6aba..pull/583973/head))
Merge: [`e75772acfd21ff836d0c543ac24e188989a73f79`](https://github.com/NixOS/nixpkgs/commit/e75772acfd21ff836d0c543ac24e188989a73f79)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42350028237/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z4hskpbqqq411qnmf6d45ws52nlb206a-seconlay-0-unstable-2026-11-05
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dzaisz55rg5anx7mzr8s1z53c8jbxfih-seconlay-0-unstable-2026-11-05
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- seconlay

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- seconlay
