From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-vscode-remote.remote-wsl: 0.104.3 -> 1.104.7
Date: Fri, 30 Oct 2026 12:12:43 +0000
Message-ID: <578824.c6522527137@nixpkgs.nixlore.dev>
In-Reply-To: <578824@nixpkgs.nixlore.dev>
References: <578824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578824#issuecomment-6522527137
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 578824`
Commit: [`2abd2b5caec2d3348f95be85b3400d342c4f8ca3`](https://github.com/NixOS/nixpkgs/commit/2abd2b5caec2d3348f95be85b3400d342c4f8ca3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2abd2b5caec2d3348f95be85b3400d342c4f8ca3..pull/578824/head))
Merge: [`cad2d91c24e664f91923f7d274b9f3877a17a396`](https://github.com/NixOS/nixpkgs/commit/cad2d91c24e664f91923f7d274b9f3877a17a396)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41051033968/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cmwk21g8wad37ygq02qp22xmvnany48j-vscode-extension-ms-vscode-remote-remote-wsl-1.104.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/13cb3xpzq2b4ixcmvmm2sxmcb59ckjb1-vscode-extension-ms-vscode-remote-remote-wsl-1.104.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6yrnhfn7lpwxizr93v5ih454bzzj5fzy-vscode-extension-ms-vscode-remote-remote-wsl-1.104.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.ms-vscode-remote.remote-wsl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.ms-vscode-remote.remote-wsl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.ms-vscode-remote.remote-wsl
