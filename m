From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tutanota-desktop: 361.261006.0 -> 368.261109.0
Date: Fri, 06 Nov 2026 04:55:18 +0000
Message-ID: <578432.c6677268253@nixpkgs.nixlore.dev>
In-Reply-To: <578432@nixpkgs.nixlore.dev>
References: <578432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578432#issuecomment-6677268253
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 578432`
Commit: [`6a47517f39d6aef56f1eb4f1b21d25b4454e1ac7`](https://github.com/NixOS/nixpkgs/commit/6a47517f39d6aef56f1eb4f1b21d25b4454e1ac7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6a47517f39d6aef56f1eb4f1b21d25b4454e1ac7..pull/578432/head))
Merge: [`0242856005edf1b8c72571e8a60f71ac3fe6b9b5`](https://github.com/NixOS/nixpkgs/commit/0242856005edf1b8c72571e8a60f71ac3fe6b9b5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42165038431/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5fdd012zankvxl6p9y3fd14rhjkalrb0-tutanota-desktop-365.261103.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9r0s5xm8lxv3ac4ixrziab2p2ljbr7pz-tutanota-desktop-365.261103.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tutanota-desktop

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tutanota-desktop
