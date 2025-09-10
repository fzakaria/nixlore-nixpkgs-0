From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdlfmt: 0.1.3 -> 0.1.4
Date: Wed, 10 Sep 2025 09:08:38 +0000
Message-ID: <441689.c3274036498@nixpkgs.nixlore.dev>
In-Reply-To: <441689@nixpkgs.nixlore.dev>
References: <441689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441689#issuecomment-3274036498
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 441689`
Commit: [`90a0ea1747ba421db41c04b10b605954c7dfd066`](https://github.com/NixOS/nixpkgs/commit/90a0ea1747ba421db41c04b10b605954c7dfd066) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/90a0ea1747ba421db41c04b10b605954c7dfd066..pull/441689/head))
Merge: [`cc6446864add6a7ea42caccbc95768471ccead43`](https://github.com/NixOS/nixpkgs/commit/cc6446864add6a7ea42caccbc95768471ccead43)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17608455034

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-441689-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rkf0fsjkn088khvnzwc11sjgn45x2xqy-kdlfmt-0.1.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-441689-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rih423zdf370qjizzw27jhf9cmjs03ia-kdlfmt-0.1.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-441689-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/xnnzxlll184x5h8icw1gx7c1w19r6jy2-kdlfmt-0.1.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-441689-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wrh6dnaz11ydc41h8bbs92bssy8r1kwj-kdlfmt-0.1.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kdlfmt

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kdlfmt

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kdlfmt

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kdlfmt
