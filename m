From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ionide.ionide-fsharp: 7.31.1 -> 8.1.0
Date: Sun, 25 Oct 2026 08:43:15 +0000
Message-ID: <578372.c6395535253@nixpkgs.nixlore.dev>
In-Reply-To: <578372@nixpkgs.nixlore.dev>
References: <578372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578372#issuecomment-6395535253
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578372`
Commit: [`095ab44923a3e058c5c6a8c1c34a0319022f3e7a`](https://github.com/NixOS/nixpkgs/commit/095ab44923a3e058c5c6a8c1c34a0319022f3e7a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/095ab44923a3e058c5c6a8c1c34a0319022f3e7a..pull/578372/head))
Merge: [`8a96cd6870f043511c2831b3f48cfac5ace46d13`](https://github.com/NixOS/nixpkgs/commit/8a96cd6870f043511c2831b3f48cfac5ace46d13)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40172370768/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mkhbh0khnq0lz0widvxn724yvch1ghl3-vscode-extension-Ionide-Ionide-fsharp-8.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n1if01bx3s8yl8wrwi6b55bl9svfhi5g-vscode-extension-Ionide-Ionide-fsharp-8.0.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8b7mdvcxqfkcp01ay45yai3bpdirjzxb-vscode-extension-Ionide-Ionide-fsharp-8.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.ionide.ionide-fsharp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.ionide.ionide-fsharp

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.ionide.ionide-fsharp
