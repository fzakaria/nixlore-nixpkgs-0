From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scarab: 2.6.0.0 -> 2.7.0.0
Date: Sun, 11 Jan 2026 17:11:22 +0000
Message-ID: <476404.c3735074177@nixpkgs.nixlore.dev>
In-Reply-To: <476404@nixpkgs.nixlore.dev>
References: <476404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476404#issuecomment-3735074177
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476404`
Commit: [`14fcc7b57d9c885fde372583536894bd229fa479`](https://github.com/NixOS/nixpkgs/commit/14fcc7b57d9c885fde372583536894bd229fa479) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/14fcc7b57d9c885fde372583536894bd229fa479..pull/476404/head))
Merge: [`7fd932f3bd73a3e3d3e6e8597281898399094af1`](https://github.com/NixOS/nixpkgs/commit/7fd932f3bd73a3e3d3e6e8597281898399094af1)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20898820400

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476404-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/13j93fayfylcfqd7gkl5wc71g6y7yfpz-scarab-2.7.0.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476404-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/m8al6qybavcqailx141zdhgxgd3wbb3w-scarab-2.7.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- scarab

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- scarab
