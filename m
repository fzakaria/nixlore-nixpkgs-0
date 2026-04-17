From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmms: 1.2.2 -> 1.2.2-unstable-2026-04-21
Date: Fri, 17 Apr 2026 14:13:09 +0000
Message-ID: <501041.c4268801133@nixpkgs.nixlore.dev>
In-Reply-To: <501041@nixpkgs.nixlore.dev>
References: <501041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501041#issuecomment-4268801133
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501041`
Commit: [`029131b8e5ff6922b3a5ad066116da909c6b7b86`](https://github.com/NixOS/nixpkgs/commit/029131b8e5ff6922b3a5ad066116da909c6b7b86) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/029131b8e5ff6922b3a5ad066116da909c6b7b86..pull/501041/head))
Merge: [`c0ddac18de7f40d42c6b6e6e071f3b690fe872b5`](https://github.com/NixOS/nixpkgs/commit/c0ddac18de7f40d42c6b6e6e071f3b690fe872b5)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24568488137

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501041-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/n2kxy42bj84x3pnp9szimlwlpf3jwg98-lmms-1.2.2-unstable-2026-04-05 \
  /nix/store/bqxgzimniyh2g8gd4pvn9hihy7bnw5k2-lmms-1.2.2-unstable-2026-04-05
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501041-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/cigmsq6rgxlcvgrhcxzr6mwi8hrmsy5r-lmms-1.2.2-unstable-2026-04-05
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
