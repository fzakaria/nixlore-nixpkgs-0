From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] node-red: 4.1.1 -> 4.1.2
Date: Fri, 05 Dec 2025 03:44:26 +0000
Message-ID: <467989.c3615182718@nixpkgs.nixlore.dev>
In-Reply-To: <467989@nixpkgs.nixlore.dev>
References: <467989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467989#issuecomment-3615182718
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 467989`
Commit: [`6b9373f0013af063bea51355c477b38acf72092b`](https://github.com/NixOS/nixpkgs/commit/6b9373f0013af063bea51355c477b38acf72092b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6b9373f0013af063bea51355c477b38acf72092b..pull/467989/head))
Merge: [`5c9e7c875af4364c3ee6b0cdfcc4edb7f9b88ed5`](https://github.com/NixOS/nixpkgs/commit/5c9e7c875af4364c3ee6b0cdfcc4edb7f9b88ed5)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19951755103

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467989-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ys5znysfiffxbzjck49pgr141sp2rnw3-node-red-4.1.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467989-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/abrd2rj87zl2vclkqv3zhr7yrhgmxi0v-node-red-4.1.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467989-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/j96wqslrppwvvwanmmrpchf3rl4wq461-node-red-4.1.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467989-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/2738vdjhwaxxsplag36hs910b850vbr7-node-red-4.1.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- node-red

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- node-red

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- node-red

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- node-red
