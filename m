From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smtp4dev: 3.8.6 -> 3.9.0, add version check
Date: Tue, 02 Sep 2025 16:01:17 +0000
Message-ID: <439599.c3245938650@nixpkgs.nixlore.dev>
In-Reply-To: <439599@nixpkgs.nixlore.dev>
References: <439599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439599#issuecomment-3245938650
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 439599`
Commit: [`545f5c6268cdbd30333d8b173ea73b12db47753c`](https://github.com/NixOS/nixpkgs/commit/545f5c6268cdbd30333d8b173ea73b12db47753c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/545f5c6268cdbd30333d8b173ea73b12db47753c..pull/439599/head))
Merge: [`4b226ecd2b6d1a434938310108d32e77eaf4f849`](https://github.com/NixOS/nixpkgs/commit/4b226ecd2b6d1a434938310108d32e77eaf4f849)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17408696361

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-439599-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3z66c0bd868qwjqgb0zq81hfh91bli1p-smtp4dev-3.9.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-439599-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/zb0ls2xwncdbrlxadrsmxsn8xzlhqmi4-smtp4dev-3.9.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-439599-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/k9v8m0rjrvyqqwpmvb5gi8iwc7nw5g43-smtp4dev-3.9.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-439599-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/li52vmc0dfwir4x0pb1fja0lc6p9w2li-smtp4dev-3.9.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- smtp4dev

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- smtp4dev

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- smtp4dev

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- smtp4dev
