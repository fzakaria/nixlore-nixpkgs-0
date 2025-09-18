From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mergiraf: 0.14.0 -> 0.15.0
Date: Thu, 18 Sep 2025 12:39:02 +0000
Message-ID: <444013.c3307233388@nixpkgs.nixlore.dev>
In-Reply-To: <444013@nixpkgs.nixlore.dev>
References: <444013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444013#issuecomment-3307233388
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 444013`
Commit: [`3c80de3a9814126f3ab41531bdec6e8b16349d3d`](https://github.com/NixOS/nixpkgs/commit/3c80de3a9814126f3ab41531bdec6e8b16349d3d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3c80de3a9814126f3ab41531bdec6e8b16349d3d..pull/444013/head))
Merge: [`56702ea26e25b06cea90e48d727a13db93be1771`](https://github.com/NixOS/nixpkgs/commit/56702ea26e25b06cea90e48d727a13db93be1771)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17828379362

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-444013-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/lcr5qw9pi83bq9vbjcz806b7hj39jgd4-mergiraf-0.15.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-444013-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1fqipng0ks5r9pxbarjy8s3lfiafg65p-mergiraf-0.15.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-444013-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5w2s9s8nn6v8q9b63gbcwjj5y5pg1zn9-mergiraf-0.15.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-444013-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4rijg61yy7lpzqq3xsp410zyd53l98vp-mergiraf-0.15.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mergiraf

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mergiraf

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mergiraf

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mergiraf
