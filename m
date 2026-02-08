From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diesel-cli-ext: 0.3.13 -> 0.3.17
Date: Sun, 08 Feb 2026 03:13:13 +0000
Message-ID: <487982.c3866026721@nixpkgs.nixlore.dev>
In-Reply-To: <487982@nixpkgs.nixlore.dev>
References: <487982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487982#issuecomment-3866026721
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 487982`
Commit: [`6be684b80e0db0ae3d75b3d4599fa216f94d7664`](https://github.com/NixOS/nixpkgs/commit/6be684b80e0db0ae3d75b3d4599fa216f94d7664) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6be684b80e0db0ae3d75b3d4599fa216f94d7664..pull/487982/head))
Merge: [`3d551f44bbf2b03fe0f36e437daa5185b5837bf5`](https://github.com/NixOS/nixpkgs/commit/3d551f44bbf2b03fe0f36e437daa5185b5837bf5)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21790899993

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-487982-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/xpnfkx8a313rawzansrl0qrr7ya3yd9l-diesel-cli-ext-0.3.17
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-487982-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/60q90ji23b80ixz8i7f41lii9bflhgpm-diesel-cli-ext-0.3.17
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-487982-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/lw94m76gz3q58rrp3d0fb89mvxb4awfm-diesel-cli-ext-0.3.17
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-487982-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/5y150w4kkdyjcb309klfrvvpjm8iv98p-diesel-cli-ext-0.3.17
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- diesel-cli-ext

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- diesel-cli-ext

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- diesel-cli-ext

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- diesel-cli-ext
