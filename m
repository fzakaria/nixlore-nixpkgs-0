From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvc: 1.18.1 -> 1.18.2
Date: Sun, 23 Nov 2025 07:13:21 +0000
Message-ID: <463710.c3567570845@nixpkgs.nixlore.dev>
In-Reply-To: <463710@nixpkgs.nixlore.dev>
References: <463710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463710#issuecomment-3567570845
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 463710`
Commit: [`d8341f3d47d2b0085221adb5296c7e660669fe4b`](https://github.com/NixOS/nixpkgs/commit/d8341f3d47d2b0085221adb5296c7e660669fe4b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d8341f3d47d2b0085221adb5296c7e660669fe4b..pull/463710/head))
Merge: [`d20d644c2e9475794819c9f8981afc71e979254e`](https://github.com/NixOS/nixpkgs/commit/d20d644c2e9475794819c9f8981afc71e979254e)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19606152011

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463710-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/7ax2nqki8g9yh8cd5vw2r77rskr2avsl-nvc-1.18.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463710-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/qpq95kg2shsmdwidgcd48v8jc5hb4a0h-nvc-1.18.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-463710-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/yy2r8528zkgwvrah74cs5lms7p7rg4kq-nvc-1.18.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-463710-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ia90bhic53xz1haa5knyfyzglkjhpyiq-nvc-1.18.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nvc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nvc

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nvc

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nvc
