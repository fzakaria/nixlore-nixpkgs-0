From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newelle: 1.0.1 -> 1.1.0
Date: Sat, 17 Jan 2026 00:03:37 +0000
Message-ID: <452824.c3762263375@nixpkgs.nixlore.dev>
In-Reply-To: <452824@nixpkgs.nixlore.dev>
References: <452824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452824#issuecomment-3762263375
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452824`
Commit: [`03d7faf954c70806e2f15ac0039c74ea08d86293`](https://github.com/NixOS/nixpkgs/commit/03d7faf954c70806e2f15ac0039c74ea08d86293) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/03d7faf954c70806e2f15ac0039c74ea08d86293..pull/452824/head))
Merge: [`caba783c45ead8c1591df00f48d96aa2ff47540a`](https://github.com/NixOS/nixpkgs/commit/caba783c45ead8c1591df00f48d96aa2ff47540a)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21084326392

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-452824-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ndzbxfsp6mh3hhccdfq7mj7i7c5n6lbz-newelle-1.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-452824-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/8k31h8lf28a552fv6w6s48g2cqvvivgy-newelle-1.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- newelle

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- newelle
