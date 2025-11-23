From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kokkos: 4.7.01 -> 5.0.0
Date: Sun, 23 Nov 2025 05:03:47 +0000
Message-ID: <464099.c3567487197@nixpkgs.nixlore.dev>
In-Reply-To: <464099@nixpkgs.nixlore.dev>
References: <464099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464099#issuecomment-3567487197
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464099`
Commit: [`ff4ca2eb1a3f41f994312111896b885a97b3827a`](https://github.com/NixOS/nixpkgs/commit/ff4ca2eb1a3f41f994312111896b885a97b3827a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ff4ca2eb1a3f41f994312111896b885a97b3827a..pull/464099/head))
Merge: [`674ebb6df05d18bfce83e06e83213a8121ea0047`](https://github.com/NixOS/nixpkgs/commit/674ebb6df05d18bfce83e06e83213a8121ea0047)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19606003918

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464099-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/90a9w49m6191999cb6mf08rjva9vdrk4-kokkos-5.0.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464099-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/waw2n4qvfi824h6dbymz5h7h4cnwjw0i-kokkos-5.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kokkos

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kokkos

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
