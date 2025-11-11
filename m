From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] amazon-q-cli: 1.18.1 -> 1.19.4
Date: Tue, 11 Nov 2025 22:24:40 +0000
Message-ID: <456265.c3518942056@nixpkgs.nixlore.dev>
In-Reply-To: <456265@nixpkgs.nixlore.dev>
References: <456265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456265#issuecomment-3518942056
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 456265`
Commit: [`c96ec11802a61a4b45dc0d33033bc2473a9c1964`](https://github.com/NixOS/nixpkgs/commit/c96ec11802a61a4b45dc0d33033bc2473a9c1964) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c96ec11802a61a4b45dc0d33033bc2473a9c1964..pull/456265/head))
Merge: [`3e6c06983a50f7338b9102278b5f63b203d91191`](https://github.com/NixOS/nixpkgs/commit/3e6c06983a50f7338b9102278b5f63b203d91191)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19279193870

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-456265-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/znky2kp5g7zijrqcbhf88as05f1vhmjs-amazon-q-cli-1.19.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-456265-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/2ysm5fv5671fd7a6x92l4h6id5s16pjp-amazon-q-cli-1.19.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-456265-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/gbwkwbhr8y1wwynwhchn9flfk2sl9xs2-amazon-q-cli-1.19.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-456265-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3dkh32f99n5g5gv6h0wp8x36xmyrzxqm-amazon-q-cli-1.19.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- amazon-q-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- amazon-q-cli

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- amazon-q-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- amazon-q-cli
