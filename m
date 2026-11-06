From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htpdate: 2.0.2 -> 2.1.0
Date: Fri, 06 Nov 2026 01:22:03 +0000
Message-ID: <583266.c6674085900@nixpkgs.nixlore.dev>
In-Reply-To: <583266@nixpkgs.nixlore.dev>
References: <583266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583266#issuecomment-6674085900
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583266`
Commit: [`ab0b414cc64a5e63a7b8fefed64080213dce3cbb`](https://github.com/NixOS/nixpkgs/commit/ab0b414cc64a5e63a7b8fefed64080213dce3cbb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ab0b414cc64a5e63a7b8fefed64080213dce3cbb..pull/583266/head))
Merge: [`f300dcf3c5f13459286e17caaf1ec9ebf26ba78e`](https://github.com/NixOS/nixpkgs/commit/f300dcf3c5f13459286e17caaf1ec9ebf26ba78e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42143093930/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lxzhpf25s7h9w1yq45ai9dxp5j0kvs9j-htpdate-2.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ck4djv4s64vx9xlv7dgw1pnjpblryvpk-htpdate-2.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- htpdate

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- htpdate
