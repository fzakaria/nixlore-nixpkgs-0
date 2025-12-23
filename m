From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] sharedown: 5.3.6 -> 5.3.6-unstable-2025-10-29
Date: Tue, 23 Dec 2025 22:14:30 +0000
Message-ID: <473687.c3688100865@nixpkgs.nixlore.dev>
In-Reply-To: <473687@nixpkgs.nixlore.dev>
References: <473687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473687#issuecomment-3688100865
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 473687`
Commit: [`01167450d79db522ea72cc33bac9739a42689729`](https://github.com/NixOS/nixpkgs/commit/01167450d79db522ea72cc33bac9739a42689729) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/01167450d79db522ea72cc33bac9739a42689729..pull/473687/head))
Merge: [`a807c874fa57ad674b5f615588379de3bf895175`](https://github.com/NixOS/nixpkgs/commit/a807c874fa57ad674b5f615588379de3bf895175)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20472689348

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473687-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/r8sw84f4qyv9mr2cmzyjlx1qn495swig-Sharedown-5.3.6-unstable-2025-12-06
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473687-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/7flgcas2pi86h69ipqk0vskpxw9yll75-Sharedown-5.3.6-unstable-2025-12-06
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sharedown

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sharedown
