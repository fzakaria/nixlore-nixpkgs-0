From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smtp4dev: 3.9.0 -> 3.10.1
Date: Mon, 15 Sep 2025 19:22:55 +0000
Message-ID: <443246.c3293595430@nixpkgs.nixlore.dev>
In-Reply-To: <443246@nixpkgs.nixlore.dev>
References: <443246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443246#issuecomment-3293595430
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 443246`
Commit: [`462b07e6bebe844d8263e3d7047616f11e5c17c8`](https://github.com/NixOS/nixpkgs/commit/462b07e6bebe844d8263e3d7047616f11e5c17c8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/462b07e6bebe844d8263e3d7047616f11e5c17c8..pull/443246/head))
Merge: [`8b836ecf839d381a22abd97994245de3989daa4b`](https://github.com/NixOS/nixpkgs/commit/8b836ecf839d381a22abd97994245de3989daa4b)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17743802041

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-443246-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/zw8zq9lsf2x7zmymli5gs6rmild4rk0x-smtp4dev-3.10.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-443246-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/516j1v9n022373g2a7p3c52rrzzm4685-smtp4dev-3.10.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-443246-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wflz2y8q2pqdawqdgvxy6npldhrg7812-smtp4dev-3.10.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-443246-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/zh99ispkalpah1vhvzfn2hdmnv5p2mxy-smtp4dev-3.10.1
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
