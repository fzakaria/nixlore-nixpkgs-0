From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rkik: 1.2.1 -> 2.0.0
Date: Tue, 30 Dec 2025 07:23:57 +0000
Message-ID: <471533.c3698520996@nixpkgs.nixlore.dev>
In-Reply-To: <471533@nixpkgs.nixlore.dev>
References: <471533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471533#issuecomment-3698520996
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 471533`
Commit: [`87d43801bf5d85b6d87ea261bacc189f6dac2be4`](https://github.com/NixOS/nixpkgs/commit/87d43801bf5d85b6d87ea261bacc189f6dac2be4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/87d43801bf5d85b6d87ea261bacc189f6dac2be4..pull/471533/head))
Merge: [`dcd46a667198a57e0bfdfbb427f77356463cb6ed`](https://github.com/NixOS/nixpkgs/commit/dcd46a667198a57e0bfdfbb427f77356463cb6ed)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/20590938862

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-471533-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g5y9117zd7c262m6bi4wzl1r4ikcvy4i-rkik-2.0.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-471533-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d035mq8ydywnhz7dg6ja9j9jfw36nayn-rkik-2.0.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-471533-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b68bs513a0ha4xjcx85rnnnsnd8v1180-rkik-2.0.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-471533-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/84gfli7i6kh2p7vc75smdfg12chg161v-rkik-2.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rkik

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rkik

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rkik

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rkik
