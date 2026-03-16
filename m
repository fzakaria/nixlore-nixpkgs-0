From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] owocr: 1.7.5-unstable-2024-06-26 -> 1.26.3
Date: Mon, 16 Mar 2026 01:14:26 +0000
Message-ID: <481819.c4064451209@nixpkgs.nixlore.dev>
In-Reply-To: <481819@nixpkgs.nixlore.dev>
References: <481819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481819#issuecomment-4064451209
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 481819`
Commit: [`4aa3945583345508737dbcce3dbf37def3263c83`](https://github.com/NixOS/nixpkgs/commit/4aa3945583345508737dbcce3dbf37def3263c83) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4aa3945583345508737dbcce3dbf37def3263c83..pull/481819/head))
Merge: [`eca5e43974f5c96e6ddddef8ea631dd3915f639d`](https://github.com/NixOS/nixpkgs/commit/eca5e43974f5c96e6ddddef8ea631dd3915f639d)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23123572705

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-481819-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/f361h03dx57hf43bb0rz57lr2pga13vl-owocr-1.26.3 \
  /nix/store/s025gyvxb2zkgnwvckqkyny4fs3x3rk8-owocr-1.26.3-dist \
  /nix/store/f429fdz1a8x7mcfwz4bzyxjh2yn8yykr-python3.13-obsws-python-5.5 \
  /nix/store/s34mnmxalcksrhb8xb76fbm7mcdnah1i-python3.13-obsws-python-5.5-dist \
  /nix/store/pg0vpxsd9d9gb1s11fv8yrrrzna8gd0j-python3.13-pynputfix-1.8.2 \
  /nix/store/nsrrc6rirvjvpsyg3hvvbfqbw88lqjcv-python3.13-pynputfix-1.8.2-dist \
  /nix/store/d1l34rgls0n5wyz8bqkaxshd2ksb079f-python3.14-obsws-python-5.5 \
  /nix/store/vim9njnav3059p9gpjihiw5q3bmg7kvs-python3.14-obsws-python-5.5-dist \
  /nix/store/8qg3f567pggqvzbsv8m467q0bd2rjciy-python3.14-pynputfix-1.8.2 \
  /nix/store/h5w5ryd6b61817qkra670czy5rnjlwss-python3.14-pynputfix-1.8.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- owocr
- owocr.dist
- python313Packages.obsws-python
- python313Packages.obsws-python.dist
- python313Packages.pynputfix
- python313Packages.pynputfix.dist
- python314Packages.obsws-python
- python314Packages.obsws-python.dist
- python314Packages.pynputfix
- python314Packages.pynputfix.dist
