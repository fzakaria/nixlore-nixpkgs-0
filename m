From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wealthfolio: 1.2.3 -> 2.1.0
Date: Thu, 18 Dec 2025 23:32:37 +0000
Message-ID: <463707.c3672735399@nixpkgs.nixlore.dev>
In-Reply-To: <463707@nixpkgs.nixlore.dev>
References: <463707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463707#issuecomment-3672735399
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 463707`
Commit: [`57ab91bd74d246b50442cd01643bc4de0a49a153`](https://github.com/NixOS/nixpkgs/commit/57ab91bd74d246b50442cd01643bc4de0a49a153) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/57ab91bd74d246b50442cd01643bc4de0a49a153..pull/463707/head))
Merge: [`be10015763a121100e3bd65c6d26d83c0e0daa46`](https://github.com/NixOS/nixpkgs/commit/be10015763a121100e3bd65c6d26d83c0e0daa46)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20354294509

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463707-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/vbcmakk1x4pbqfqf3958kzbymx4a7frd-wealthfolio-2.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463707-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/17cr671h86490dwzhgyljjnzmljk9lj2-wealthfolio-2.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wealthfolio

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wealthfolio

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
