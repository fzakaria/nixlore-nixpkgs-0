From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.usernamehw.errorlens: 3.29.0 -> 3.30.0
Date: Sun, 25 Oct 2026 09:23:39 +0000
Message-ID: <578143.c6395905328@nixpkgs.nixlore.dev>
In-Reply-To: <578143@nixpkgs.nixlore.dev>
References: <578143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578143#issuecomment-6395905328
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578143`
Commit: [`954bc1d3addc3ea7302ab58a228c983f46f8e612`](https://github.com/NixOS/nixpkgs/commit/954bc1d3addc3ea7302ab58a228c983f46f8e612) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/954bc1d3addc3ea7302ab58a228c983f46f8e612..pull/578143/head))
Merge: [`dce7563735724e919abdd9339248aa9ac23c9539`](https://github.com/NixOS/nixpkgs/commit/dce7563735724e919abdd9339248aa9ac23c9539)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40179776936/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lfbgyilqaz7dc5ngqnwci7p2gxphi4ab-vscode-extension-usernamehw-errorlens-3.30.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/shf7bwhmc9bvdpsdxq90hkmn1bkflcbc-vscode-extension-usernamehw-errorlens-3.30.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vp3v373hz2mlc48bjdhqj1fqzpabj98g-vscode-extension-usernamehw-errorlens-3.30.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.usernamehw.errorlens

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.usernamehw.errorlens

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.usernamehw.errorlens
