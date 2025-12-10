From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] par-lang: 0-unstable-2025-12-02 -> 0-unstable-2025-12-04
Date: Wed, 10 Dec 2025 16:16:21 +0000
Message-ID: <469631.c3637877064@nixpkgs.nixlore.dev>
In-Reply-To: <469631@nixpkgs.nixlore.dev>
References: <469631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469631#issuecomment-3637877064
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 469631`
Commit: [`3a00309b9659c2c51b3a75cdc7183515d453bbd5`](https://github.com/NixOS/nixpkgs/commit/3a00309b9659c2c51b3a75cdc7183515d453bbd5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3a00309b9659c2c51b3a75cdc7183515d453bbd5..pull/469631/head))
Merge: [`2b589303ed6027e58fee96bc074a6c01bcff26c6`](https://github.com/NixOS/nixpkgs/commit/2b589303ed6027e58fee96bc074a6c01bcff26c6)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/20104972004

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-469631-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6d318q78ixh6p6l5k98q11fcp69x8wq0-par-lang-0-unstable-2025-12-04
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-469631-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ddd7gya24px42a2lzx2zbfjk3qa3s74i-par-lang-0-unstable-2025-12-04
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-469631-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9vmz4lgix0qiwhkk84kv0nldlk2vyvjx-par-lang-0-unstable-2025-12-04
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-469631-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mxjj8fmab1abl6ckjzcc4y6ai7p88y1q-par-lang-0-unstable-2025-12-04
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
