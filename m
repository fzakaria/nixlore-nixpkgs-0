From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odyssey: 1.3 -> 1.5.0
Date: Tue, 24 Mar 2026 00:48:02 +0000
Message-ID: <502873.c4114656258@nixpkgs.nixlore.dev>
In-Reply-To: <502873@nixpkgs.nixlore.dev>
References: <502873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502873#issuecomment-4114656258
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502873`
Commit: [`27b187f55395b8a188191a1956ad87905f2ec435`](https://github.com/NixOS/nixpkgs/commit/27b187f55395b8a188191a1956ad87905f2ec435) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/27b187f55395b8a188191a1956ad87905f2ec435..pull/502873/head))
Merge: [`a21e75f47b6fb845b7407d5421029f26e6057d30`](https://github.com/NixOS/nixpkgs/commit/a21e75f47b6fb845b7407d5421029f26e6057d30)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23467521567

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502873-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/fz6wqk8pm4qcjh6n0b2jylxz5wrw256l-odyssey-1.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- odyssey

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
