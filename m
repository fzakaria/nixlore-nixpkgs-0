From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] licensed: regenerate lockfiles
Date: Sat, 22 Nov 2025 15:57:46 +0000
Message-ID: <464033.c3566830506@nixpkgs.nixlore.dev>
In-Reply-To: <464033@nixpkgs.nixlore.dev>
References: <464033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464033#issuecomment-3566830506
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464033`
Commit: [`c2367e068cbc8704cffc240d7435e4d2f5bb9a6d`](https://github.com/NixOS/nixpkgs/commit/c2367e068cbc8704cffc240d7435e4d2f5bb9a6d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c2367e068cbc8704cffc240d7435e4d2f5bb9a6d..pull/464033/head))
Merge: [`ba872be30263b455664c7ea0597b497e11bc6fe6`](https://github.com/NixOS/nixpkgs/commit/ba872be30263b455664c7ea0597b497e11bc6fe6)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19597801636

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464033-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bq2yz9yz884fndbjgw0z0xixyaxhm2kz-licensed-5.0.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464033-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/h0hlgvi01jkdn1xvxzgfqmkb2qmaz6a0-licensed-5.0.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- licensed

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- licensed

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
