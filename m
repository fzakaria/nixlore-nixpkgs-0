From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eslint: 10.2.1 -> 10.3.0
Date: Sun, 03 May 2026 03:11:27 +0000
Message-ID: <516025.c4365277693@nixpkgs.nixlore.dev>
In-Reply-To: <516025@nixpkgs.nixlore.dev>
References: <516025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516025#issuecomment-4365277693
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 516025`
Commit: [`b2095a7052feb712cacea97d608167039cdaad5c`](https://github.com/NixOS/nixpkgs/commit/b2095a7052feb712cacea97d608167039cdaad5c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b2095a7052feb712cacea97d608167039cdaad5c..pull/516025/head))
Merge: [`e012e2ba5d2f060c57cc31afa2c9a40456b1d0ab`](https://github.com/NixOS/nixpkgs/commit/e012e2ba5d2f060c57cc31afa2c9a40456b1d0ab)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/25268344010

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-516025-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/jykyzffb4mk2ks78q7g3q25wfxm4dv7r-eslint-10.3.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-516025-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/kf7723kpz445nsnqgsysimfqqpk67r89-eslint-10.3.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-516025-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/j1ss5lhf1ig1wwq0vis9gispfwbi2c86-eslint-10.3.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-516025-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/cgzpj7q3a4faci7kbfzksi8p1csbgmnq-eslint-10.3.0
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
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- eslint

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- eslint
