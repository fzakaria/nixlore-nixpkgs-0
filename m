From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.davidanson.vscode-markdownlint: 0.60.0 -> 0.61.1
Date: Mon, 22 Dec 2025 21:01:36 +0000
Message-ID: <473089.c3684139096@nixpkgs.nixlore.dev>
In-Reply-To: <473089@nixpkgs.nixlore.dev>
References: <473089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473089#issuecomment-3684139096
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 473089`
Commit: [`e1c08cf9929215db46f0e1bf1ffa9be6dfb1e4f4`](https://github.com/NixOS/nixpkgs/commit/e1c08cf9929215db46f0e1bf1ffa9be6dfb1e4f4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e1c08cf9929215db46f0e1bf1ffa9be6dfb1e4f4..pull/473089/head))
Merge: [`1485b2d98f1d5bbb9d4891abd4bcc822b07651c3`](https://github.com/NixOS/nixpkgs/commit/1485b2d98f1d5bbb9d4891abd4bcc822b07651c3)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20443711567

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473089-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/0g985z2yp1mcjdfb5wqqdx2hvkb4zs87-vscode-extension-DavidAnson-vscode-markdownlint-0.61.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473089-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/jpxl5rihrk3r4z8in3ldgiqfc2q6s6dm-vscode-extension-DavidAnson-vscode-markdownlint-0.61.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-473089-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/jaxfr061qncqbdjvfv7h8npf6jxl3afb-vscode-extension-DavidAnson-vscode-markdownlint-0.61.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-473089-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/cxmm5afbnrmvvaddvm8gl2174492b3p3-vscode-extension-DavidAnson-vscode-markdownlint-0.61.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.davidanson.vscode-markdownlint

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.davidanson.vscode-markdownlint

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.davidanson.vscode-markdownlint

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.davidanson.vscode-markdownlint
