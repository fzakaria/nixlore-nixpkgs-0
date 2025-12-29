From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-tool: unstable-2020-05-19 -> 0.27-unstable-2025-10-17
Date: Mon, 29 Dec 2025 23:46:09 +0000
Message-ID: <465388.c3697818335@nixpkgs.nixlore.dev>
In-Reply-To: <465388@nixpkgs.nixlore.dev>
References: <465388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465388#issuecomment-3697818335
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 465388`
Commit: [`f140dc3672e48286306a09f277cdce4b963cb722`](https://github.com/NixOS/nixpkgs/commit/f140dc3672e48286306a09f277cdce4b963cb722) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f140dc3672e48286306a09f277cdce4b963cb722..pull/465388/head))
Merge: [`1a6e63b77bcd529932a409467051fef09e0f7cd6`](https://github.com/NixOS/nixpkgs/commit/1a6e63b77bcd529932a409467051fef09e0f7cd6)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20585091645

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465388-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/jaxihz9kcf71dn2j4jmhdmfp05y73kyp-cc-tool-0.27-unstable-2025-10-17
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465388-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3d9pwmrxl98absxziss67c2zbzjm803i-cc-tool-0.27-unstable-2025-10-17
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-465388-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/jv6xgqchp1n877nks83656yw4z20l391-cc-tool-0.27-unstable-2025-10-17
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-465388-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/n4ng0msank50cdfqcv4xw6yv3hn7kchz-cc-tool-0.27-unstable-2025-10-17
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cc-tool

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cc-tool

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cc-tool

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cc-tool
