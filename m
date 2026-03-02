From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: 0.0.415 -> 0.0.420; disable auto update
Date: Mon, 02 Mar 2026 22:59:23 +0000
Message-ID: <495050.c3987478827@nixpkgs.nixlore.dev>
In-Reply-To: <495050@nixpkgs.nixlore.dev>
References: <495050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495050#issuecomment-3987478827
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 495050`
Commit: [`8deb04521ab34f0f77ad189ef9cb6ea19bfd5314`](https://github.com/NixOS/nixpkgs/commit/8deb04521ab34f0f77ad189ef9cb6ea19bfd5314) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8deb04521ab34f0f77ad189ef9cb6ea19bfd5314..pull/495050/head))
Merge: [`246b3438e891e578d7ebedd3be5eac0303a5dfe4`](https://github.com/NixOS/nixpkgs/commit/246b3438e891e578d7ebedd3be5eac0303a5dfe4)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22599436814

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-495050-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/0s5mfl8jp0fp4hdvbpw8j0ygd8hrlbz3-github-copilot-cli-0.0.420
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-495050-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/k3dhs44g2kz30xfj7ls0id5kg64c1myh-github-copilot-cli-0.0.420
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-495050-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/s7mck7qp52jmksm6k8as5d6l084ggk4l-github-copilot-cli-0.0.420
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-495050-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/a27m9ziwm9qxnvijqh9fmzs1k6y758ra-github-copilot-cli-0.0.420
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- github-copilot-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- github-copilot-cli

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- github-copilot-cli

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- github-copilot-cli
