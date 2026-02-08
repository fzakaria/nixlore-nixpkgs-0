From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unison-ucm: 1.0.2 -> 1.1.0
Date: Sun, 08 Feb 2026 02:14:51 +0000
Message-ID: <486765.c3865955470@nixpkgs.nixlore.dev>
In-Reply-To: <486765@nixpkgs.nixlore.dev>
References: <486765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486765#issuecomment-3865955470
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 486765`
Commit: [`77b0d737d133ecc6f9edc508370978c76e7fc7b7`](https://github.com/NixOS/nixpkgs/commit/77b0d737d133ecc6f9edc508370978c76e7fc7b7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/77b0d737d133ecc6f9edc508370978c76e7fc7b7..pull/486765/head))
Merge: [`00dd8f1824cdb8ea70440edcc510f4250622ea34`](https://github.com/NixOS/nixpkgs/commit/00dd8f1824cdb8ea70440edcc510f4250622ea34)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21790542461

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-486765-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/0vmw3xpjfj8pwpi8pcvk21vhx58k9nq9-unison-code-manager-1.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-486765-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/f4jr8r7ywrxgvqzshrasyyq3aw6h6all-unison-code-manager-1.1.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-486765-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/l2nypaf4yzwvq3nr8jv4kn0g9427j4py-unison-code-manager-1.1.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-486765-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/n6ml4nrzhhmn2chmkl7vcy42dcjzialv-unison-code-manager-1.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- unison-ucm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- unison-ucm

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- unison-ucm

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- unison-ucm
