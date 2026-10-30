From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.illixion.vscode-vibrancy-continued: 1.4.0 -> 1.6.0
Date: Fri, 30 Oct 2026 06:03:50 +0000
Message-ID: <580400.c6516173651@nixpkgs.nixlore.dev>
In-Reply-To: <580400@nixpkgs.nixlore.dev>
References: <580400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580400#issuecomment-6516173651
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580400`
Commit: [`45bdc6786f7b6d78e09c691590ee9543b4b44fb9`](https://github.com/NixOS/nixpkgs/commit/45bdc6786f7b6d78e09c691590ee9543b4b44fb9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/45bdc6786f7b6d78e09c691590ee9543b4b44fb9..pull/580400/head))
Merge: [`e70e0abc4bfb615e64b42e2ef8642923ef2b8a08`](https://github.com/NixOS/nixpkgs/commit/e70e0abc4bfb615e64b42e2ef8642923ef2b8a08)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41011489158/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z4ff3i990ns2rabfgp7na1v0h90jci05-vscode-extension-illixion-vscode-vibrancy-continued-1.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xawxvjxlxmanzhj08q922424f2yn2i2s-vscode-extension-illixion-vscode-vibrancy-continued-1.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/436ji7xxa6jiadrf31fv3b71lhsi9nsd-vscode-extension-illixion-vscode-vibrancy-continued-1.6.0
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
