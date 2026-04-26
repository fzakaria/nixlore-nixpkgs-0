From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] packwiz: 0-unstable-2025-01-19 -> 0-unstable-2026-02-18, add bddvlpr to maintainers
Date: Sun, 26 Apr 2026 01:43:19 +0000
Message-ID: <507828.c4321016559@nixpkgs.nixlore.dev>
In-Reply-To: <507828@nixpkgs.nixlore.dev>
References: <507828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507828#issuecomment-4321016559
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 507828`
Commit: [`a2f7282554fc73d8674d7599b486c80107c19db6`](https://github.com/NixOS/nixpkgs/commit/a2f7282554fc73d8674d7599b486c80107c19db6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a2f7282554fc73d8674d7599b486c80107c19db6..pull/507828/head))
Merge: [`a8976bf76c98509185f87667baf40167409c2adc`](https://github.com/NixOS/nixpkgs/commit/a8976bf76c98509185f87667baf40167409c2adc)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24945418794

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-507828-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/9xmixnlssrm6w6a825ip881mrj66xz4i-packwiz-0-unstable-2026-02-18
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-507828-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/5dy7pdk2vi21ar35vclgfh1hi36cw4xx-packwiz-0-unstable-2026-02-18
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-507828-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/splhz4hqfy9ly637yns0bh4i9wr4kfbp-packwiz-0-unstable-2026-02-18
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-507828-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6rdcsdwkjn3w2438hmf6iklbmf2w2bx8-packwiz-0-unstable-2026-02-18
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- packwiz

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- packwiz

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- packwiz

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- packwiz
