From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oscar64: v1.32.263 -> v1.32.265
Date: Sat, 25 Oct 2025 16:13:37 +0000
Message-ID: <455571.c3446872197@nixpkgs.nixlore.dev>
In-Reply-To: <455571@nixpkgs.nixlore.dev>
References: <455571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455571#issuecomment-3446872197
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 455571`
Commit: [`963c466f4ddd82a5e132decabcc37f44ee60304f`](https://github.com/NixOS/nixpkgs/commit/963c466f4ddd82a5e132decabcc37f44ee60304f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/963c466f4ddd82a5e132decabcc37f44ee60304f..pull/455571/head))
Merge: [`e86d4428f9aa2ce7e3efdf23802d9eb48cc3913b`](https://github.com/NixOS/nixpkgs/commit/e86d4428f9aa2ce7e3efdf23802d9eb48cc3913b)

Logs: https://github.com/nekowinston/nixpkgs-review-gha/actions/runs/18805268928

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-455571-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/afy1hdx5rp4iycf6qw902b6xx79bvqw6-oscar64-1.32.264
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-455571-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/symgp96y9qhfacr5vdgszpb54d4zrhp9-oscar64-1.32.264
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-455571-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/xjqgky363w95j0shss0imjpzxlhgfhsl-oscar64-1.32.264
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-455571-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/vi2m6hrz132lv00w8ma7gy0hg2hpwk55-oscar64-1.32.264
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- oscar64

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- oscar64

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- oscar64

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- oscar64
