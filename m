From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.illixion.vscode-vibrancy-continued: 1.6.0 -> 1.6.2
Date: Sun, 22 Nov 2026 08:32:50 +0000
Message-ID: <591608.c7076584678@nixpkgs.nixlore.dev>
In-Reply-To: <591608@nixpkgs.nixlore.dev>
References: <591608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591608#issuecomment-7076584678
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591608`
Commit: [`7b5422c06625d323733598f786ef563475593140`](https://github.com/NixOS/nixpkgs/commit/7b5422c06625d323733598f786ef563475593140) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7b5422c06625d323733598f786ef563475593140..pull/591608/head))
Merge: [`f0cf03c0260e21fce6425ae6baa67ed05c38f51f`](https://github.com/NixOS/nixpkgs/commit/f0cf03c0260e21fce6425ae6baa67ed05c38f51f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45000395997/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lsmnv0y0gsghyxc28nq3zy4x8d9y492n-vscode-extension-illixion-vscode-vibrancy-continued-1.6.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zzm9180byzdfnj9q52p1ikwkdcl3p254-vscode-extension-illixion-vscode-vibrancy-continued-1.6.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/667azng6n76q69aqwfb161dq0jppkc9g-vscode-extension-illixion-vscode-vibrancy-continued-1.6.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.illixion.vscode-vibrancy-continued

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.illixion.vscode-vibrancy-continued

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.illixion.vscode-vibrancy-continued
