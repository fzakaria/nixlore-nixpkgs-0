From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.11] modrinth-app-unwrapped: 0.10.30 -> 0.12.4
Date: Sun, 26 Apr 2026 02:22:30 +0000
Message-ID: <500758.c4321078721@nixpkgs.nixlore.dev>
In-Reply-To: <500758@nixpkgs.nixlore.dev>
References: <500758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500758#issuecomment-4321078721
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 500758`
Commit: [`bc06dead629503f04902926073ae538b98abca8b`](https://github.com/NixOS/nixpkgs/commit/bc06dead629503f04902926073ae538b98abca8b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bc06dead629503f04902926073ae538b98abca8b..pull/500758/head))
Merge: [`46600a174b8efe33f059268ae878c8833dea227f`](https://github.com/NixOS/nixpkgs/commit/46600a174b8efe33f059268ae878c8833dea227f)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24945752474

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-500758-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rbjxxpsay5sdhmmz7ag3hj8zvhlpzvfl-modrinth-app-unwrapped-0.12.4 \
  /nix/store/jfd16jnln4a96dvrv8247d2xcl5b6d3a-modrinth-app-0.12.4
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- modrinth-app
- modrinth-app-unwrapped
