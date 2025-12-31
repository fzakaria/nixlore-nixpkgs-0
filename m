From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bit-logo: 0.1.0 -> 0.3.0
Date: Wed, 31 Dec 2025 22:43:22 +0000
Message-ID: <465830.c3702987860@nixpkgs.nixlore.dev>
In-Reply-To: <465830@nixpkgs.nixlore.dev>
References: <465830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465830#issuecomment-3702987860
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 465830`
Commit: [`a03c4579f495eefea7187599119b68a294e39468`](https://github.com/NixOS/nixpkgs/commit/a03c4579f495eefea7187599119b68a294e39468) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a03c4579f495eefea7187599119b68a294e39468..pull/465830/head))
Merge: [`a105fae9f5b8a578d9b2fb9d1776aee17d96aa96`](https://github.com/NixOS/nixpkgs/commit/a105fae9f5b8a578d9b2fb9d1776aee17d96aa96)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/20628294893

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465830-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nqmmn5mq1z56q0nzl726l62m3zcynhsw-bit-logo-0.3.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465830-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8ly7nhqdwzwj46qpsyvgil5fw2qm91j0-bit-logo-0.3.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-465830-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gvsp90rk38dvn9cy48iqaf5fp6wzha4b-bit-logo-0.3.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-465830-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ppwygyqdkv6655z6bqhv21gyk5fsl5yq-bit-logo-0.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bit-logo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bit-logo

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- bit-logo

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- bit-logo
