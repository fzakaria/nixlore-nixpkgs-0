From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlf: 1.4.1 -> 1.4.1-unstable-2026-03-27
Date: Tue, 05 May 2026 00:39:41 +0000
Message-ID: <512561.c4375654457@nixpkgs.nixlore.dev>
In-Reply-To: <512561@nixpkgs.nixlore.dev>
References: <512561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512561#issuecomment-4375654457
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512561`
Commit: [`7362e80be8bd9addc7c70de662cddb417ecc8d6a`](https://github.com/NixOS/nixpkgs/commit/7362e80be8bd9addc7c70de662cddb417ecc8d6a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7362e80be8bd9addc7c70de662cddb417ecc8d6a..pull/512561/head))
Merge: [`a4f6e069c160a2c9728d2f101dd63604cc7dcc95`](https://github.com/NixOS/nixpkgs/commit/a4f6e069c160a2c9728d2f101dd63604cc7dcc95)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/25351365669

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512561-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/7mr8m6vsh8pyfzvi67qgffsz58g32ily-tlf-1.4.1-unstable-2026-03-27
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512561-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/am87airhmrbna8p7p6lrv93ygdwyn223-tlf-1.4.1-unstable-2026-03-27
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tlf

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tlf

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
