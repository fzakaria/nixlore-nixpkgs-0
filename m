From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] synapse-admin-etkecc: 0.11.1-etke52 -> 0.11.1-etke53
Date: Thu, 05 Feb 2026 13:29:47 +0000
Message-ID: <487231.c3853671992@nixpkgs.nixlore.dev>
In-Reply-To: <487231@nixpkgs.nixlore.dev>
References: <487231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487231#issuecomment-3853671992
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 487231`
Commit: [`e8d76024e0c99efef12936f5f08b48979e5258f1`](https://github.com/NixOS/nixpkgs/commit/e8d76024e0c99efef12936f5f08b48979e5258f1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e8d76024e0c99efef12936f5f08b48979e5258f1..pull/487231/head))
Merge: [`afc43c1c4eaddad12a5a6f36ef31a7b19c28a8b7`](https://github.com/NixOS/nixpkgs/commit/afc43c1c4eaddad12a5a6f36ef31a7b19c28a8b7)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/21713010852

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-487231-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/yf6py2190gdwy9g27rlvpjz3wx8ak9s3-synapse-admin-etkecc-0.11.1-etke53
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-487231-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/p7ijira5xnspbvkc7hdyip2p2snjr808-synapse-admin-etkecc-0.11.1-etke53
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- synapse-admin-etkecc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- synapse-admin-etkecc
