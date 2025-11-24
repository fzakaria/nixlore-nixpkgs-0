From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i18next-cli: 1.20.4 -> 1.24.21, link to CHANGELOG.md instead of github release page
Date: Mon, 24 Nov 2025 03:58:03 +0000
Message-ID: <464451.c3568843186@nixpkgs.nixlore.dev>
In-Reply-To: <464451@nixpkgs.nixlore.dev>
References: <464451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464451#issuecomment-3568843186
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464451`
Commit: [`6fbc1cea0ab3f8d3811eef229433847dc515e3b9`](https://github.com/NixOS/nixpkgs/commit/6fbc1cea0ab3f8d3811eef229433847dc515e3b9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6fbc1cea0ab3f8d3811eef229433847dc515e3b9..pull/464451/head))
Merge: [`4237db0176c61c02444690096dc67dd8b73d50e0`](https://github.com/NixOS/nixpkgs/commit/4237db0176c61c02444690096dc67dd8b73d50e0)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19622746071

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464451-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/dbmpgisswyhik4pplgwb4j3ql47s25sd-i18next-cli-1.24.21
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464451-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/vv86yzf2ly8mrliv0bkwk3i7h3d09ww0-i18next-cli-1.24.21
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464451-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/zm6c7ddsr293m2l51p7zasy6cjrj51ih-i18next-cli-1.24.21
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464451-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/43xpdrgdz0di4z68nawa7fc18sdf2v7n-i18next-cli-1.24.21
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- i18next-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- i18next-cli

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- i18next-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- i18next-cli
