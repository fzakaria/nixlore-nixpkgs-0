From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mint: 0.24.1 -> 0.28.1
Date: Sat, 06 Dec 2025 17:09:50 +0000
Message-ID: <468470.c3620711440@nixpkgs.nixlore.dev>
In-Reply-To: <468470@nixpkgs.nixlore.dev>
References: <468470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468470#issuecomment-3620711440
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 468470`
Commit: [`19c71fd02e021855444944c9b960c07b9678d2a3`](https://github.com/NixOS/nixpkgs/commit/19c71fd02e021855444944c9b960c07b9678d2a3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/19c71fd02e021855444944c9b960c07b9678d2a3..pull/468470/head))
Merge: [`b5afe3cfc2502496fab6becebac4af85803fec23`](https://github.com/NixOS/nixpkgs/commit/b5afe3cfc2502496fab6becebac4af85803fec23)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19991507152

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468470-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/pxbibl4fv7xc911ksnjmvx1qnzys0c66-mint-0.28.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468470-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/piqbq1cnr95v2kw9pbvbgqak40wkj22b-mint-0.28.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-468470-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/5gz1db4fh2c75p5ffckbrmsvrbmc2kc3-mint-0.28.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-468470-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/n3manf3kq883s0wh0q1qsbc0ij1d9wy7-mint-0.28.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mint

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mint

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mint

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mint
