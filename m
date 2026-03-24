From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bupc: 2020.12.0 -> 2022.10.0
Date: Tue, 24 Mar 2026 01:28:47 +0000
Message-ID: <502354.c4114774599@nixpkgs.nixlore.dev>
In-Reply-To: <502354@nixpkgs.nixlore.dev>
References: <502354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502354#issuecomment-4114774599
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502354`
Commit: [`edb0c8df50b0496f518cc389c40ddff5f0dbac5c`](https://github.com/NixOS/nixpkgs/commit/edb0c8df50b0496f518cc389c40ddff5f0dbac5c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/edb0c8df50b0496f518cc389c40ddff5f0dbac5c..pull/502354/head))
Merge: [`63a1ac7b0eeb8e757d6f1e064527571c1aa033fa`](https://github.com/NixOS/nixpkgs/commit/63a1ac7b0eeb8e757d6f1e064527571c1aa033fa)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23468437938

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502354-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/pn1ppwsq0n9gnfb2dr0wgjg91dhii3fa-berkeley_upc-2022.10.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502354-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/dwd41j3k0dcsfdz2r69g69jff0cn9cbn-berkeley_upc-2022.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bupc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bupc
