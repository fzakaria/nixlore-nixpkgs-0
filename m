From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acsccid: 1.1.12 -> 1.1.13
Date: Sun, 23 Nov 2025 06:57:44 +0000
Message-ID: <463933.c3567560305@nixpkgs.nixlore.dev>
In-Reply-To: <463933@nixpkgs.nixlore.dev>
References: <463933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463933#issuecomment-3567560305
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 463933`
Commit: [`718427668b3aaf5dd3c1d7a278e7aff7ab56e8aa`](https://github.com/NixOS/nixpkgs/commit/718427668b3aaf5dd3c1d7a278e7aff7ab56e8aa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/718427668b3aaf5dd3c1d7a278e7aff7ab56e8aa..pull/463933/head))
Merge: [`48b81b5202f177ecb2f3b7ed3c93e0fcf481173d`](https://github.com/NixOS/nixpkgs/commit/48b81b5202f177ecb2f3b7ed3c93e0fcf481173d)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19606090626

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463933-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/2k67ls9xl83l0hgx42h2f0ns08kcbnbv-acsccid-1.1.13
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463933-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/f9aizxn9p9b72flz5xy190dcxpn1pcna-acsccid-1.1.13
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-463933-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/71xdjhaqhzwmxbpx2xv7ppxp9nfljmx8-acsccid-1.1.13
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-463933-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/x6nxxwwbsa6q096a3g57q7pnj9mh4jcj-acsccid-1.1.13
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- acsccid

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- acsccid

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- acsccid

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- acsccid
