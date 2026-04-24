From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin: 2.3.20 -> 2.3.21
Date: Fri, 24 Apr 2026 01:40:26 +0000
Message-ID: <512800.c4309804314@nixpkgs.nixlore.dev>
In-Reply-To: <512800@nixpkgs.nixlore.dev>
References: <512800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512800#issuecomment-4309804314
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512800`
Commit: [`35dc8d5a4e9b8b23db1621d3cecc1df05e2110aa`](https://github.com/NixOS/nixpkgs/commit/35dc8d5a4e9b8b23db1621d3cecc1df05e2110aa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/35dc8d5a4e9b8b23db1621d3cecc1df05e2110aa..pull/512800/head))
Merge: [`ae70cc5f508fc6e4486c5c05d5c6ca9a56988dfe`](https://github.com/NixOS/nixpkgs/commit/ae70cc5f508fc6e4486c5c05d5c6ca9a56988dfe)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24867372401

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512800-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/9ympg2cy0lk6z6rl995ivzqk9a5a7701-kotlin-2.3.21 \
  /nix/store/c4saj23m9nayaaw0mf4pbrr5g4h6x6y8-pkl-0.31.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512800-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/dpcbxg0nwrglaz5mx4sg1kdnkxgm3qn3-kotlin-2.3.21 \
  /nix/store/jcmhzvji3wi4h1j0y5mqlpmkhycwx9zf-pkl-0.31.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-512800-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/78f7xypc04k2kgncrbpx9kv1nmiqw4wc-kotlin-2.3.21 \
  /nix/store/rbfjwykwky6q23d4ynz77p1mwkajrj6n-pkl-0.31.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-512800-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/xrw0g58app8pyiwifskp2gprvmaqj76q-kotlin-2.3.21 \
  /nix/store/04xcwjmz2gb10amd9q3fv5h6rb7nsn64-pkl-0.31.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- kotlin
- pkl

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- kotlin
- pkl

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 2 packages built:

- kotlin
- pkl

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 2 packages built:

- kotlin
- pkl
