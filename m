From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synapse-admin-etkecc: 0.11.1-etke49 -> 0.11.1-etke50
Date: Fri, 05 Dec 2025 12:32:29 +0000
Message-ID: <468077.c3616740089@nixpkgs.nixlore.dev>
In-Reply-To: <468077@nixpkgs.nixlore.dev>
References: <468077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468077#issuecomment-3616740089
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 468077`
Commit: [`302ab2285d8c39591d3f64ec4d45b9b1568c4e3d`](https://github.com/NixOS/nixpkgs/commit/302ab2285d8c39591d3f64ec4d45b9b1568c4e3d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/302ab2285d8c39591d3f64ec4d45b9b1568c4e3d..pull/468077/head))
Merge: [`fa5ef25520809efd2861c0b978ac82a6d8de29de`](https://github.com/NixOS/nixpkgs/commit/fa5ef25520809efd2861c0b978ac82a6d8de29de)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19962756942

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468077-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4gcbj8y7fr2p55ygm02j89r1v4qdm6zq-synapse-admin-etkecc-0.11.1-etke50
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468077-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mn41dbhva524jv3nn8achnw3k3hv0wwr-synapse-admin-etkecc-0.11.1-etke50
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-468077-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/43ayw1b4snk0aj439awiv5qdnrkbskgc-synapse-admin-etkecc-0.11.1-etke50
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- synapse-admin-etkecc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- synapse-admin-etkecc

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- synapse-admin-etkecc

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- synapse-admin-etkecc
