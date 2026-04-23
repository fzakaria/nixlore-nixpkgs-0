From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmms: 1.2.2 -> 1.2.2-unstable-2026-04-21
Date: Thu, 23 Apr 2026 21:33:48 +0000
Message-ID: <501041.c4308324343@nixpkgs.nixlore.dev>
In-Reply-To: <501041@nixpkgs.nixlore.dev>
References: <501041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501041#issuecomment-4308324343
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501041`
Commit: [`a37c00f048c6f84e77eb6bdd96a088e5eef8eb52`](https://github.com/NixOS/nixpkgs/commit/a37c00f048c6f84e77eb6bdd96a088e5eef8eb52) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a37c00f048c6f84e77eb6bdd96a088e5eef8eb52..pull/501041/head))
Merge: [`23f13ed2effae5cb7f0c4f819ec80baed7c96f07`](https://github.com/NixOS/nixpkgs/commit/23f13ed2effae5cb7f0c4f819ec80baed7c96f07)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24858956694

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501041-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bpbn6v3g389jymv7gmxdz4yb5dvimbvg-lmms-1.2.2-unstable-2026-04-21 \
  /nix/store/nv8z9cx1z115g3wj36w5yf7cshpcqnwg-lmms-1.2.2-unstable-2026-04-21
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501041-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/jwllv8a0kkfj00faawdfmz2y4c7hwyxi-lmms-1.2.2-unstable-2026-04-21
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- lmms
- lmms-full

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lmms

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
