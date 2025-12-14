From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-binstall: 1.16.3 -> 1.16.4
Date: Sun, 14 Dec 2025 22:18:44 +0000
Message-ID: <470848.c3652286925@nixpkgs.nixlore.dev>
In-Reply-To: <470848@nixpkgs.nixlore.dev>
References: <470848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470848#issuecomment-3652286925
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 470848`
Commit: [`c21a6ac3c09e57722f48cb4a32daf9c8a5ffed9c`](https://github.com/NixOS/nixpkgs/commit/c21a6ac3c09e57722f48cb4a32daf9c8a5ffed9c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c21a6ac3c09e57722f48cb4a32daf9c8a5ffed9c..pull/470848/head))
Merge: [`4f925432dcf4e7d5004770ce7523fa0df1082b7d`](https://github.com/NixOS/nixpkgs/commit/4f925432dcf4e7d5004770ce7523fa0df1082b7d)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20214650140

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470848-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/biw65vg4224kd8bf8slxh7lm3knm2p65-cargo-binstall-1.16.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470848-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/z49rj8k6ni51x6baklkk6k47p00i7sm1-cargo-binstall-1.16.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-470848-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/wn3xffkcpy1dic9xd6vq24sxc053jy59-cargo-binstall-1.16.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-470848-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/0y0br4gkc55zxa0p52ig1cpfj11kaz79-cargo-binstall-1.16.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cargo-binstall

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cargo-binstall

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cargo-binstall

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cargo-binstall
