From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [25.11] radicle-desktop: 0.8.0 -> 0.10.0
Date: Fri, 24 Apr 2026 10:15:14 +0000
Message-ID: <513038.c4312406551@nixpkgs.nixlore.dev>
In-Reply-To: <513038@nixpkgs.nixlore.dev>
References: <513038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513038#issuecomment-4312406551
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513038`
Commit: [`14080e1971fe7bc2bba8a9e80e42676242dbcc05`](https://github.com/NixOS/nixpkgs/commit/14080e1971fe7bc2bba8a9e80e42676242dbcc05) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/14080e1971fe7bc2bba8a9e80e42676242dbcc05..pull/513038/head))
Merge: [`95ea2a44c6259d14960d101a7f093d52392faf1f`](https://github.com/NixOS/nixpkgs/commit/95ea2a44c6259d14960d101a7f093d52392faf1f)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/24883253565

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513038-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/szivkpysiq3618y0lw2k5anndzvfl2vg-radicle-desktop-0.10.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513038-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/kwx0b7d4y7bm2hin91dlz4s1rf201ji7-radicle-desktop-0.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- radicle-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- radicle-desktop

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
