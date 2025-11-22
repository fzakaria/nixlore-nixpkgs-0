From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eslint: 9.35.0 -> 9.39.1
Date: Sat, 22 Nov 2025 01:55:15 +0000
Message-ID: <463903.c3565287067@nixpkgs.nixlore.dev>
In-Reply-To: <463903@nixpkgs.nixlore.dev>
References: <463903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463903#issuecomment-3565287067
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 463903`
Commit: [`659f6079e4315adf8142b71eebaf8bcd12ebdf50`](https://github.com/NixOS/nixpkgs/commit/659f6079e4315adf8142b71eebaf8bcd12ebdf50) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/659f6079e4315adf8142b71eebaf8bcd12ebdf50..pull/463903/head))
Merge: [`8ea1166ae53c4ca4a21b5b59d6d164262f9b8292`](https://github.com/NixOS/nixpkgs/commit/8ea1166ae53c4ca4a21b5b59d6d164262f9b8292)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19588376724

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463903-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/wprg8b4bivizrv74yvg9k7nxyllaj03w-eslint-9.39.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463903-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/77jvk5jisgmdyxjwwn77zm92yaa1hwa5-eslint-9.39.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-463903-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/r2rv3la0g0f6x8g33smzn9xwg7nhcq9n-eslint-9.39.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-463903-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/lfq5l447snrfb9m107mp66hzhnjfgx96-eslint-9.39.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- eslint

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- eslint

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- eslint

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- eslint
