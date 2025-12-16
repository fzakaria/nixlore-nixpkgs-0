From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilt: 0.35.2 -> 0.36.0
Date: Tue, 16 Dec 2025 03:03:07 +0000
Message-ID: <471010.c3658516644@nixpkgs.nixlore.dev>
In-Reply-To: <471010@nixpkgs.nixlore.dev>
References: <471010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471010#issuecomment-3658516644
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 471010`
Commit: [`a5029a03a52960b3f723d138ab776c45d867cb7f`](https://github.com/NixOS/nixpkgs/commit/a5029a03a52960b3f723d138ab776c45d867cb7f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a5029a03a52960b3f723d138ab776c45d867cb7f..pull/471010/head))
Merge: [`071967d4517888bba4439be08f98dc00da21c1da`](https://github.com/NixOS/nixpkgs/commit/071967d4517888bba4439be08f98dc00da21c1da)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20254652879

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-471010-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/h99wnhngj6s1vfw299gh5c5pin7qlc5f-tilt-0.36.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-471010-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/97rl3wg542qbzvlwb6pks3di8z5rwkji-tilt-0.36.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-471010-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bka59akxjr1zg8zghmhmzrbkmd7h9rki-tilt-0.36.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-471010-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/2ac000v9ki4ai6vyl4h0f4flfgijx427-tilt-0.36.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tilt

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tilt

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tilt

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tilt
