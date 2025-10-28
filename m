From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-job: 0.3.0 -> 0.4.0
Date: Tue, 28 Oct 2025 21:58:28 +0000
Message-ID: <456570.c3458686202@nixpkgs.nixlore.dev>
In-Reply-To: <456570@nixpkgs.nixlore.dev>
References: <456570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456570#issuecomment-3458686202
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 456570`
Commit: [`0b9949e9298d705b88d830e8a5eab1c9d0ff26b6`](https://github.com/NixOS/nixpkgs/commit/0b9949e9298d705b88d830e8a5eab1c9d0ff26b6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0b9949e9298d705b88d830e8a5eab1c9d0ff26b6..pull/456570/head))
Merge: [`2d633a5cf6aad1a0cd82fd73f98686002d07d437`](https://github.com/NixOS/nixpkgs/commit/2d633a5cf6aad1a0cd82fd73f98686002d07d437)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18888134107

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-456570-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8phxl6inx5b9dri5hzmwawlg2xrqsn39-radicle-job-0.4.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-456570-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9whj2wmyg3w2ry3h8wn04kjwfcafimj6-radicle-job-0.4.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-456570-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/k59l3mzlg86dj8f8dy0hmik8bf5rbgnz-radicle-job-0.4.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-456570-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fvcsayw2x5h0djf4byyfckh32y89nlbv-radicle-job-0.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- radicle-job

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- radicle-job

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- radicle-job

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- radicle-job
