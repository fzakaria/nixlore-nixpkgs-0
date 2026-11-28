From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.banacorn.agda-mode: 0.10.11 -> 0.10.12
Date: Sat, 28 Nov 2026 12:16:17 +0000
Message-ID: <594535.c7239111419@nixpkgs.nixlore.dev>
In-Reply-To: <594535@nixpkgs.nixlore.dev>
References: <594535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594535#issuecomment-7239111419
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594535`
Commit: [`65d993b4046612e0364c2eaee80ed1961326e34e`](https://github.com/NixOS/nixpkgs/commit/65d993b4046612e0364c2eaee80ed1961326e34e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/65d993b4046612e0364c2eaee80ed1961326e34e..pull/594535/head))
Merge: [`ba49d8807019f1356e2f3140f1e5dcb41513e89d`](https://github.com/NixOS/nixpkgs/commit/ba49d8807019f1356e2f3140f1e5dcb41513e89d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46143465908/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fphb4qry8cavi4hci6zdvxn4hw0fpywa-vscode-extension-banacorn-agda-mode-0.10.12
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/866hv1mf750lryvd3nj90100wkaswxfj-vscode-extension-banacorn-agda-mode-0.10.12
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/91c2k2v8rb8zh6lhh3xn3jb9zng4wgba-vscode-extension-banacorn-agda-mode-0.10.12
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.banacorn.agda-mode

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.banacorn.agda-mode

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.banacorn.agda-mode
