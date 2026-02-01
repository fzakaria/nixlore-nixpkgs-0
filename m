From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rathole: 0.5.0-unstable-2024-06-06 -> 0.5.0-unstable-2025-07-29
Date: Sun, 01 Feb 2026 20:35:08 +0000
Message-ID: <481598.c3831966625@nixpkgs.nixlore.dev>
In-Reply-To: <481598@nixpkgs.nixlore.dev>
References: <481598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481598#issuecomment-3831966625
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 481598`
Commit: [`038841f6edb0d847f817ed845bf12610f4486c78`](https://github.com/NixOS/nixpkgs/commit/038841f6edb0d847f817ed845bf12610f4486c78) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/038841f6edb0d847f817ed845bf12610f4486c78..pull/481598/head))
Merge: [`a97e14c831eb19598b6acd025f122e46a59cc470`](https://github.com/NixOS/nixpkgs/commit/a97e14c831eb19598b6acd025f122e46a59cc470)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21569568296

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-481598-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/kfqnp00g153ka0i7a25xaby0l7vxgg39-rathole-0.5.0-unstable-2025-07-29
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-481598-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/knvx8g3s8zyfl2kj93731w920p9x0js6-rathole-0.5.0-unstable-2025-07-29
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-481598-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/r6rnrv4rkifyh5vy6bmv05klcw0nxgka-rathole-0.5.0-unstable-2025-07-29
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-481598-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/cvfbic3j96vb6bv56ga3778m4lkz5f8s-rathole-0.5.0-unstable-2025-07-29
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rathole

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rathole

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- rathole

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- rathole
