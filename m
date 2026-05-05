From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] storrent: 0-unstable-2023-01-14 -> 0-unstable-2026-01-08
Date: Tue, 05 May 2026 00:40:26 +0000
Message-ID: <511802.c4375656871@nixpkgs.nixlore.dev>
In-Reply-To: <511802@nixpkgs.nixlore.dev>
References: <511802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511802#issuecomment-4375656871
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511802`
Commit: [`aa347d6855fab890b9199acb3271630a3f431e35`](https://github.com/NixOS/nixpkgs/commit/aa347d6855fab890b9199acb3271630a3f431e35) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aa347d6855fab890b9199acb3271630a3f431e35..pull/511802/head))
Merge: [`022249698adcc71b086536ecc379d6952e5d9da8`](https://github.com/NixOS/nixpkgs/commit/022249698adcc71b086536ecc379d6952e5d9da8)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/25351418695

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511802-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bsbpg9xlslp0r5mzzi3zrin2vqba9dy9-storrent-0-unstable-2026-01-08
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511802-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/73i5vwal6iah6rvxqizhn233qq99jzzi-storrent-0-unstable-2026-01-08
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- storrent

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- storrent

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
