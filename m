From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.stylelint.vscode-stylelint: 2.2.1 -> 3.0.0
Date: Wed, 11 Nov 2026 14:19:56 +0000
Message-ID: <584627.c6798295399@nixpkgs.nixlore.dev>
In-Reply-To: <584627@nixpkgs.nixlore.dev>
References: <584627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584627#issuecomment-6798295399
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 584627`
Commit: [`bfb9ab907cd39f945223b96d04c5410b956c95d9`](https://github.com/NixOS/nixpkgs/commit/bfb9ab907cd39f945223b96d04c5410b956c95d9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bfb9ab907cd39f945223b96d04c5410b956c95d9..pull/584627/head))
Merge: [`ffafd4b1adee6296f3961cdd3e8634c7e36e4c09`](https://github.com/NixOS/nixpkgs/commit/ffafd4b1adee6296f3961cdd3e8634c7e36e4c09)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43036190860/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i7c86yvncan0n3ip5f8lji24ayby847r-vscode-extension-stylelint-vscode-stylelint-3.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n8vhq3n8f6jgk8k5rfprb19wv5zl54j7-vscode-extension-stylelint-vscode-stylelint-3.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z13r9xz4cp9ch1wpy53mwmh8qnswk4y9-vscode-extension-stylelint-vscode-stylelint-3.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.stylelint.vscode-stylelint

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.stylelint.vscode-stylelint

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.stylelint.vscode-stylelint
