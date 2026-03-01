From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] jabref: fix for gradle 9.3.0
Date: Sun, 01 Mar 2026 19:59:20 +0000
Message-ID: <493292.c3980917155@nixpkgs.nixlore.dev>
In-Reply-To: <493292@nixpkgs.nixlore.dev>
References: <493292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493292#issuecomment-3980917155
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#493292](https://github.com/NixOS/nixpkgs/pull/493292)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 493292`
Commit: [`701314c4043abcc4b8fb07c199aa79b6a8ca6e83`](https://github.com/NixOS/nixpkgs/commit/701314c4043abcc4b8fb07c199aa79b6a8ca6e83) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/701314c4043abcc4b8fb07c199aa79b6a8ca6e83..pull/493292/head))
Merge: [`d24694af1b84c96be01a3fd5bc8085c99c275f42`](https://github.com/NixOS/nixpkgs/commit/d24694af1b84c96be01a3fd5bc8085c99c275f42)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22550649789

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-493292-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/41qiqjdz8rrbnlxzc5cfdcd2j3l3kbl6-jabref-6.0-alpha.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-493292-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/jr1y3ba03hkb05jcdrcfrnji4xh99p2n-jabref-6.0-alpha.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jabref

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jabref

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
