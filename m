From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anubis: 1.20.0 -> 1.21.0
Date: Thu, 17 Jul 2025 16:18:09 +0000
Message-ID: <426136.c3084662590@nixpkgs.nixlore.dev>
In-Reply-To: <426136@nixpkgs.nixlore.dev>
References: <426136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426136#issuecomment-3084662590
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 426136`
Commit: [`192be5c8f5811752b8134347c312dfcb7d1ef287`](https://github.com/NixOS/nixpkgs/commit/192be5c8f5811752b8134347c312dfcb7d1ef287) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/192be5c8f5811752b8134347c312dfcb7d1ef287..pull/426136/head))
Merge: [`3733712f12b4eaa08b6fa7d7583a00eb253e41b3`](https://github.com/NixOS/nixpkgs/commit/3733712f12b4eaa08b6fa7d7583a00eb253e41b3)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16350188898

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-426136-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/g36ylmf6h34j9916w0w9y64744a29nap-anubis-1.21.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-426136-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jzwgz0760vwfgzfbbxna20yirhgvad4a-anubis-1.21.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-426136-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2bfhmnpkwjl2sfcik1f76600hdl8dz2z-anubis-1.21.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- anubis

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- anubis

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- anubis

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- anubis
