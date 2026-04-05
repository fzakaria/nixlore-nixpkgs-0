From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eslint: 10.1.0 -> 10.2.0
Date: Sun, 05 Apr 2026 21:57:08 +0000
Message-ID: <507081.c4189593368@nixpkgs.nixlore.dev>
In-Reply-To: <507081@nixpkgs.nixlore.dev>
References: <507081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507081#issuecomment-4189593368
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 507081`
Commit: [`764749240e310f7a21c0b57e99d7bfab5713786d`](https://github.com/NixOS/nixpkgs/commit/764749240e310f7a21c0b57e99d7bfab5713786d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/764749240e310f7a21c0b57e99d7bfab5713786d..pull/507081/head))
Merge: [`19ac3cc22b0ca31f875366561868d4f9f0dc2e19`](https://github.com/NixOS/nixpkgs/commit/19ac3cc22b0ca31f875366561868d4f9f0dc2e19)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24011252247

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-507081-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/lal7zwgp9gcz510n75f3vnmnikip1faz-eslint-10.2.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-507081-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3bngxg051v98fnxx7976sn04i9ibli65-eslint-10.2.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-507081-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/xc8947z6pp07s3fjs69sad4xms79knfw-eslint-10.2.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-507081-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rcg4gz98w5kbrxjc8c26xmavga0fmq20-eslint-10.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- eslint

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- eslint

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- eslint

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- eslint
