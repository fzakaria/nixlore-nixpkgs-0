From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] synapse-admin-etkecc: 0.11.1-etke49 -> 0.11.1-etke50
Date: Fri, 05 Dec 2025 14:44:58 +0000
Message-ID: <468125.c3617213012@nixpkgs.nixlore.dev>
In-Reply-To: <468125@nixpkgs.nixlore.dev>
References: <468125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468125#issuecomment-3617213012
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 468125`
Commit: [`8103e2e40ce55b41b07114552d6ad08943215865`](https://github.com/NixOS/nixpkgs/commit/8103e2e40ce55b41b07114552d6ad08943215865) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8103e2e40ce55b41b07114552d6ad08943215865..pull/468125/head))
Merge: [`862bc0839d62726f0ad99198ca892f5fa6320096`](https://github.com/NixOS/nixpkgs/commit/862bc0839d62726f0ad99198ca892f5fa6320096)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19966279886

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468125-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4gcbj8y7fr2p55ygm02j89r1v4qdm6zq-synapse-admin-etkecc-0.11.1-etke50
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468125-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mn41dbhva524jv3nn8achnw3k3hv0wwr-synapse-admin-etkecc-0.11.1-etke50
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-468125-aarch64-darwin \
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
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- synapse-admin-etkecc
