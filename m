From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siyuan: 3.6.0 -> 3.6.1
Date: Tue, 24 Mar 2026 00:40:15 +0000
Message-ID: <502753.c4114621152@nixpkgs.nixlore.dev>
In-Reply-To: <502753@nixpkgs.nixlore.dev>
References: <502753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502753#issuecomment-4114621152
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502753`
Commit: [`68c6bc9644c05251c8ea138bdced7baa27c2a050`](https://github.com/NixOS/nixpkgs/commit/68c6bc9644c05251c8ea138bdced7baa27c2a050) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/68c6bc9644c05251c8ea138bdced7baa27c2a050..pull/502753/head))
Merge: [`0e9e38575d8f197bbb279c99467e7f3593f09214`](https://github.com/NixOS/nixpkgs/commit/0e9e38575d8f197bbb279c99467e7f3593f09214)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23467148529

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502753-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/kg3cc789p8ivddd5yfp5cbmdi05avl7i-siyuan-3.6.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502753-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/zya4xlrz3qz0vqdqn25fbn7bzry4qqx7-siyuan-3.6.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- siyuan

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- siyuan
