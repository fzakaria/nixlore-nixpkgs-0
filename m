From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.05] dua: 2.29.4 -> 2.31.0
Date: Sat, 02 Aug 2025 13:37:19 +0000
Message-ID: <430375.c3146506302@nixpkgs.nixlore.dev>
In-Reply-To: <430375@nixpkgs.nixlore.dev>
References: <430375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430375#issuecomment-3146506302
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 430375`
Commit: [`7292c629cd7e76cc09d6d5f292e8c57b67d838ab`](https://github.com/NixOS/nixpkgs/commit/7292c629cd7e76cc09d6d5f292e8c57b67d838ab) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7292c629cd7e76cc09d6d5f292e8c57b67d838ab..pull/430375/head))
Merge: [`27a43cdad6ec0bbf34eadba5b85e74c16dbd29a7`](https://github.com/NixOS/nixpkgs/commit/27a43cdad6ec0bbf34eadba5b85e74c16dbd29a7)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16694074727

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-430375-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vgs6ixn9ydh7vbxaqwrwy9qcwdq86raa-dua-2.31.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-430375-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ifb747miysi3afv2nwsllfpm84phdxxi-dua-2.31.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-430375-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/c4baif0sy3azxj7vf3pn8pv69lfxk6fr-dua-2.31.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dua

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dua

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dua

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dua
