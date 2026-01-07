From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treemd: 0.5.4 -> 0.5.5
Date: Wed, 07 Jan 2026 00:42:24 +0000
Message-ID: <477545.c3716880447@nixpkgs.nixlore.dev>
In-Reply-To: <477545@nixpkgs.nixlore.dev>
References: <477545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477545#issuecomment-3716880447
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 477545`
Commit: [`a84ef31402d045d5969cdc86531804799177d735`](https://github.com/NixOS/nixpkgs/commit/a84ef31402d045d5969cdc86531804799177d735) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a84ef31402d045d5969cdc86531804799177d735..pull/477545/head))
Merge: [`4b31c1b390ed241c5b4500d74bf8e8021d514c8e`](https://github.com/NixOS/nixpkgs/commit/4b31c1b390ed241c5b4500d74bf8e8021d514c8e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/20766227755

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-477545-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x2msfi1ackagr7c72k8isww2va27f16y-treemd-0.5.5
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-477545-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j3rn9nzw9350zdzs19ck4685bbq7f8bb-treemd-0.5.5
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-477545-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9zk4zhpl9x89smy86g92g52x0ivz9g73-treemd-0.5.5
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-477545-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ccrv835cpfq6y3s1728l8cy2kbizjrf6-treemd-0.5.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- treemd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- treemd

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- treemd

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- treemd
