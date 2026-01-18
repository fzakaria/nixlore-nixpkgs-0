From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.entsoe-apy: 0.7.0 -> 0.8.1
Date: Sun, 18 Jan 2026 18:00:59 +0000
Message-ID: <478654.c3765552755@nixpkgs.nixlore.dev>
In-Reply-To: <478654@nixpkgs.nixlore.dev>
References: <478654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478654#issuecomment-3765552755
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 478654`
Commit: [`473084c525798ba8dfbfcb49c64e178dc85c83d3`](https://github.com/NixOS/nixpkgs/commit/473084c525798ba8dfbfcb49c64e178dc85c83d3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/473084c525798ba8dfbfcb49c64e178dc85c83d3..pull/478654/head))
Merge: [`33f56b81f1041f49c662ca0735aeada35fa1c377`](https://github.com/NixOS/nixpkgs/commit/33f56b81f1041f49c662ca0735aeada35fa1c377)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21115534052

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-478654-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/fgmm4dwrrvc1jsfkxys1mszs14dqk5wz-python3.13-entsoe-apy-0.8.1 \
  /nix/store/hc0s5c1s2ib69l6hxd74xbw50sfajig9-python3.13-entsoe-apy-0.8.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-478654-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/7vccax7k1wl4g0300glpsxfy6w7p3pz1-python3.13-entsoe-apy-0.8.1 \
  /nix/store/fh39sh2mas3k1ikrylpm5sj4dxn3p736-python3.13-entsoe-apy-0.8.1-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-478654-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/l0yriqksm85pagpl0ra3dw1p7fsc8ch7-python3.13-entsoe-apy-0.8.1 \
  /nix/store/n3bnwc5xz8419y737aii63191y0grsqz-python3.13-entsoe-apy-0.8.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-478654-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/0mpibbj6liwris915v5nl5s7rh2qgxi3-python3.13-entsoe-apy-0.8.1 \
  /nix/store/ii82afmbz9r2iz23z9vhha0k5kgd3d33-python3.13-entsoe-apy-0.8.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.entsoe-apy
- python313Packages.entsoe-apy.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.entsoe-apy
- python313Packages.entsoe-apy.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- python313Packages.entsoe-apy
- python313Packages.entsoe-apy.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- python313Packages.entsoe-apy
- python313Packages.entsoe-apy.dist
