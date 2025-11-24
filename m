From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] par-lang: init at 0-unstable-2025-11-20
Date: Mon, 24 Nov 2025 19:02:52 +0000
Message-ID: <464135.c3572280623@nixpkgs.nixlore.dev>
In-Reply-To: <464135@nixpkgs.nixlore.dev>
References: <464135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464135#issuecomment-3572280623
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464135`
Commit: [`83b8b4be250f87372a5e474c0f127b027dcc462c`](https://github.com/NixOS/nixpkgs/commit/83b8b4be250f87372a5e474c0f127b027dcc462c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/83b8b4be250f87372a5e474c0f127b027dcc462c..pull/464135/head))
Merge: [`7ee8176e61080c8e70f697892b33d08472f607a8`](https://github.com/NixOS/nixpkgs/commit/7ee8176e61080c8e70f697892b33d08472f607a8)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19645377593

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464135-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/whnm256swfkzxb93mh0ivdksq8di1yvx-par-lang-0-unstable-2025-11-20
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464135-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/n6f9ln3drq6ysh1rh4376k9ldhdid085-par-lang-0-unstable-2025-11-20
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464135-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rkb687ws36g4g3y68zbrjk54b2gp8n9k-par-lang-0-unstable-2025-11-20
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464135-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gczn3mk7g22z33g7spz69n93c1585lqb-par-lang-0-unstable-2025-11-20
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- par-lang

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- par-lang

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- par-lang

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- par-lang
