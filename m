From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.visualjj.visualjj: 0.35.4 -> 0.36.1
Date: Mon, 19 Oct 2026 10:45:57 +0000
Message-ID: <575787.c6265414729@nixpkgs.nixlore.dev>
In-Reply-To: <575787@nixpkgs.nixlore.dev>
References: <575787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575787#issuecomment-6265414729
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575787`
Commit: [`015e2b9e80aab8e9b0c7dc8e896da7de48751a31`](https://github.com/NixOS/nixpkgs/commit/015e2b9e80aab8e9b0c7dc8e896da7de48751a31) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/015e2b9e80aab8e9b0c7dc8e896da7de48751a31..pull/575787/head))
Merge: [`a3f1d52489c4c64b2374cab0b0873bba570420f0`](https://github.com/NixOS/nixpkgs/commit/a3f1d52489c4c64b2374cab0b0873bba570420f0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39239062359/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l7ym3kvv381w1fc7176ibbl041kp08p6-vscode-extension-visualjj-visualjj-0.36.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sb7ax7hwl99c7f88qsp1cbaph4kfrr8v-vscode-extension-visualjj-visualjj-0.36.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/83m7cdp9v2zgf76bf49sxdjwhjxiz7p6-vscode-extension-visualjj-visualjj-0.36.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.visualjj.visualjj

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.visualjj.visualjj

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.visualjj.visualjj
