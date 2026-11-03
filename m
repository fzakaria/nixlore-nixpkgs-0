From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ziglang.vscode-zig: 0.6.19 -> 0.7.0
Date: Tue, 03 Nov 2026 09:59:25 +0000
Message-ID: <581417.c6600604249@nixpkgs.nixlore.dev>
In-Reply-To: <581417@nixpkgs.nixlore.dev>
References: <581417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581417#issuecomment-6600604249
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581417`
Commit: [`db14c13b57377d5e2962188f0d1d77709d4515df`](https://github.com/NixOS/nixpkgs/commit/db14c13b57377d5e2962188f0d1d77709d4515df) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/db14c13b57377d5e2962188f0d1d77709d4515df..pull/581417/head))
Merge: [`80c6698818d708ac061bb227c8afd4acc54ed87a`](https://github.com/NixOS/nixpkgs/commit/80c6698818d708ac061bb227c8afd4acc54ed87a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41613357358/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y528narn7cvjpz2j3l6jl9fm0kjcdryx-vscode-extension-ziglang-vscode-zig-0.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7frp509vqcchsw3817cdg9i01knlgxr8-vscode-extension-ziglang-vscode-zig-0.7.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h9ljfmrqi4z8m28jdw2b79pcgzywincv-vscode-extension-ziglang-vscode-zig-0.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.ziglang.vscode-zig

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.ziglang.vscode-zig

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.ziglang.vscode-zig
