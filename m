From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-desktop: 0.9.0 -> 0.10.0
Date: Fri, 24 Apr 2026 08:30:32 +0000
Message-ID: <513015.c4311761007@nixpkgs.nixlore.dev>
In-Reply-To: <513015@nixpkgs.nixlore.dev>
References: <513015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513015#issuecomment-4311761007
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513015`
Commit: [`86a80d4b86d4b1b5d1ccb78e1d21f504299077dd`](https://github.com/NixOS/nixpkgs/commit/86a80d4b86d4b1b5d1ccb78e1d21f504299077dd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/86a80d4b86d4b1b5d1ccb78e1d21f504299077dd..pull/513015/head))
Merge: [`bb3f2f70dfd2ba7dca42f68fe60ae7ab4da15c0c`](https://github.com/NixOS/nixpkgs/commit/bb3f2f70dfd2ba7dca42f68fe60ae7ab4da15c0c)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/24878987879

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513015-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/iv88mvg5hp5fa6c39i1bfgq7x7j10xrm-radicle-desktop-0.10.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513015-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/r8rklad2xh4hvhlnc816lj1nyxvz9g8s-radicle-desktop-0.10.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513015-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/x72lhgskfl8qidgl9yz2cb2zb7m7ybgi-radicle-desktop-0.10.0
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
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- radicle-desktop
