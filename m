From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.tuttieee.emacs-mcx: 0.111.5 -> 0.111.8
Date: Tue, 03 Nov 2026 08:59:28 +0000
Message-ID: <581591.c6599460046@nixpkgs.nixlore.dev>
In-Reply-To: <581591@nixpkgs.nixlore.dev>
References: <581591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581591#issuecomment-6599460046
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581591`
Commit: [`0836f17372929f235db8923c486c96823d41b145`](https://github.com/NixOS/nixpkgs/commit/0836f17372929f235db8923c486c96823d41b145) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0836f17372929f235db8923c486c96823d41b145..pull/581591/head))
Merge: [`81f4876f73c5274f20df8465c2d372f12a517c96`](https://github.com/NixOS/nixpkgs/commit/81f4876f73c5274f20df8465c2d372f12a517c96)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41605442700/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/88gyn4rkr7fdsi9c5gy6lfxh7qq4n867-vscode-extension-tuttieee-emacs-mcx-0.111.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c60pr79wi6a2c157whj71anms996zlbi-vscode-extension-tuttieee-emacs-mcx-0.111.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2fq8mja34ml70dv0dkrkz2ivhhflhxfm-vscode-extension-tuttieee-emacs-mcx-0.111.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.tuttieee.emacs-mcx

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.tuttieee.emacs-mcx

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.tuttieee.emacs-mcx
