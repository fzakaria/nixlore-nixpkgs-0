From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dawarich: 0.37.3 -> 1.3.1
Date: Sat, 28 Feb 2026 01:43:35 +0000
Message-ID: <485771.c3976022045@nixpkgs.nixlore.dev>
In-Reply-To: <485771@nixpkgs.nixlore.dev>
References: <485771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485771#issuecomment-3976022045
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 485771`
Commit: [`cc638722b931f8f6444570a78383fd41d58afdb2`](https://github.com/NixOS/nixpkgs/commit/cc638722b931f8f6444570a78383fd41d58afdb2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cc638722b931f8f6444570a78383fd41d58afdb2..pull/485771/head))
Merge: [`1148e7ea193502af5313374910620ef7dc095d7e`](https://github.com/NixOS/nixpkgs/commit/1148e7ea193502af5313374910620ef7dc095d7e)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22510582660

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-485771-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6cv04f617s481zglzylikd6plavimm53-dawarich-1.3.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-485771-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/dv70mxdxjib4qhqfhsycpr2n09q6sxj7-dawarich-1.3.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dawarich

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dawarich

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
