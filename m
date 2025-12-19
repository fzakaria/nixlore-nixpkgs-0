From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shavee: fix missing src
Date: Fri, 19 Dec 2025 00:32:45 +0000
Message-ID: <472203.c3672869267@nixpkgs.nixlore.dev>
In-Reply-To: <472203@nixpkgs.nixlore.dev>
References: <472203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472203#issuecomment-3672869267
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 472203`
Commit: [`0d9279c82d17bb8343a22fd49fc458b194aa371e`](https://github.com/NixOS/nixpkgs/commit/0d9279c82d17bb8343a22fd49fc458b194aa371e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0d9279c82d17bb8343a22fd49fc458b194aa371e..pull/472203/head))
Merge: [`53c07467b460d524d44f8ae212b67d15678d09f2`](https://github.com/NixOS/nixpkgs/commit/53c07467b460d524d44f8ae212b67d15678d09f2)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20355669641

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-472203-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/vqn9vwzbknnh8wri2c8fmngzr9r912c5-shavee-0.7.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-472203-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/i3zb7h96axi36hy9pn26zwp54vrfp4yg-shavee-0.7.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- shavee

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- shavee
