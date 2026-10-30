From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.astral-sh.ty: 2026.78.0 -> 2026.84.0
Date: Fri, 30 Oct 2026 10:31:08 +0000
Message-ID: <579273.c6520557597@nixpkgs.nixlore.dev>
In-Reply-To: <579273@nixpkgs.nixlore.dev>
References: <579273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579273#issuecomment-6520557597
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579273`
Commit: [`301040a5214d8c9e27519bbf523d9b6b5baf979c`](https://github.com/NixOS/nixpkgs/commit/301040a5214d8c9e27519bbf523d9b6b5baf979c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/301040a5214d8c9e27519bbf523d9b6b5baf979c..pull/579273/head))
Merge: [`535d4be063bd493eb5f1e4c7d815db8f1bb604b8`](https://github.com/NixOS/nixpkgs/commit/535d4be063bd493eb5f1e4c7d815db8f1bb604b8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41040221991/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l7zr7pilmz416r5n0xm84h5zs56vy48k-vscode-extension-astral-sh-ty-2026.84.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z27qh76sj0vq5fln4pfqsac8x59d8c7m-vscode-extension-astral-sh-ty-2026.84.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/awi8c26kc3kf16pasg8whgf0pqv1pxsb-vscode-extension-astral-sh-ty-2026.84.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.astral-sh.ty

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.astral-sh.ty

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.astral-sh.ty
