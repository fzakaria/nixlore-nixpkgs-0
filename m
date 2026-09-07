From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rad-key: 0.2.0 -> 0.2.1
Date: Mon, 07 Sep 2026 17:36:41 +0000
Message-ID: <560950.c5574015991@nixpkgs.nixlore.dev>
In-Reply-To: <560950@nixpkgs.nixlore.dev>
References: <560950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560950#issuecomment-5574015991
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`1acf00f`](https://github.com/Defelo/nixpkgs-review-gha/commit/1acf00fad45157765695c7fbdeb5f7151ae42b92))

Command: `nixpkgs-review pr 560950`
Commit: [`cefb51ff73ccc9d0e26e23b9e47ba501ed94c4ca`](https://github.com/NixOS/nixpkgs/commit/cefb51ff73ccc9d0e26e23b9e47ba501ed94c4ca) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cefb51ff73ccc9d0e26e23b9e47ba501ed94c4ca..pull/560950/head))
Merge: [`3579211099d1a30cb7ac11f03d29ce1a1dd62fb3`](https://github.com/NixOS/nixpkgs/commit/3579211099d1a30cb7ac11f03d29ce1a1dd62fb3)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/34148035843/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rfc2i73iyffxpvqi6y39csb94nq5jpxp-rad-key-0.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fgmbjdbgny9c7gbp5vhhmhrf7r6zx8lh-rad-key-0.2.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bnkpvzrav7mg9a9d33z1g6m3bxdvdnax-rad-key-0.2.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- rad-key

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- rad-key

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- rad-key
