From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.julialang.language-julia: 1.215.2 -> 1.219.2
Date: Sat, 20 Jun 2026 16:34:12 +0000
Message-ID: <533647.c4759042077@nixpkgs.nixlore.dev>
In-Reply-To: <533647@nixpkgs.nixlore.dev>
References: <533647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533647#issuecomment-4759042077
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 533647`
Commit: [`efadfb712156e629a44037ebd257210a13e7f73c`](https://github.com/NixOS/nixpkgs/commit/efadfb712156e629a44037ebd257210a13e7f73c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/efadfb712156e629a44037ebd257210a13e7f73c..pull/533647/head))
Merge: [`b7ff01950fc9cec6edd9fd5bf536b6be81880ca8`](https://github.com/NixOS/nixpkgs/commit/b7ff01950fc9cec6edd9fd5bf536b6be81880ca8)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27876758313/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/ynd0g53jb9plm0w3b7maq7q050g8a9cn-vscode-extension-julialang-language-julia-1.219.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/51y0kmambnyb6dsayvawszsqvch192k0-vscode-extension-julialang-language-julia-1.219.2
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/309kzkhivmdynlr3r7kxlapg7ds3l82m-vscode-extension-julialang-language-julia-1.219.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/cicyj0qr9865485a2ii10vd0gqkvgkf4-vscode-extension-julialang-language-julia-1.219.2
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- vscode-extensions.julialang.language-julia

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- vscode-extensions.julialang.language-julia

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- vscode-extensions.julialang.language-julia

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- vscode-extensions.julialang.language-julia
