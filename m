From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] synapse-admin-etkecc: 0.11.1-etke50 -> 0.11.1-etke51
Date: Tue, 06 Jan 2026 16:05:44 +0000
Message-ID: <477472.c3715285448@nixpkgs.nixlore.dev>
In-Reply-To: <477472@nixpkgs.nixlore.dev>
References: <477472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477472#issuecomment-3715285448
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 477472`
Commit: [`c047f85a58ee23601ba5c336e2d158ab9d5084b4`](https://github.com/NixOS/nixpkgs/commit/c047f85a58ee23601ba5c336e2d158ab9d5084b4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c047f85a58ee23601ba5c336e2d158ab9d5084b4..pull/477472/head))
Merge: [`5b23b1d0f314292318fd3df5da21a74749b61458`](https://github.com/NixOS/nixpkgs/commit/5b23b1d0f314292318fd3df5da21a74749b61458)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/20753982683

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-477472-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/da60f153zgfs5api11cwlyk70add6kci-synapse-admin-etkecc-0.11.1-etke51
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-477472-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rag0wxjw90zskfl5vfqcw9xcdndm96bz-synapse-admin-etkecc-0.11.1-etke51
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- synapse-admin-etkecc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- synapse-admin-etkecc
