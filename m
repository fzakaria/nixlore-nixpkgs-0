From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oscar64: v1.32.263 -> v1.32.265
Date: Sat, 01 Nov 2025 23:16:54 +0000
Message-ID: <455571.c3476950473@nixpkgs.nixlore.dev>
In-Reply-To: <455571@nixpkgs.nixlore.dev>
References: <455571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455571#issuecomment-3476950473
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 455571`
Commit: [`16eb3425dfca1b8247379d91c7362e23bfd36373`](https://github.com/NixOS/nixpkgs/commit/16eb3425dfca1b8247379d91c7362e23bfd36373) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/16eb3425dfca1b8247379d91c7362e23bfd36373..pull/455571/head))
Merge: [`4c63673a48d6983f596e2eda8d0bfd31e1e09267`](https://github.com/NixOS/nixpkgs/commit/4c63673a48d6983f596e2eda8d0bfd31e1e09267)

Logs: https://github.com/nekowinston/nixpkgs-review-gha/actions/runs/19003830321

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-455571-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/zrji1d24i464870cl77ghhn7mlmywrq9-oscar64-1.32.265
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-455571-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/vry09qfxh3629j6ibayw8lc31pisyzz2-oscar64-1.32.265
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-455571-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/21qkz79dj86h45009xcwb2786z2k9nss-oscar64-1.32.265
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-455571-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/hh1wx49db23z6n0pzda10hihq6d8x7yz-oscar64-1.32.265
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
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- oscar64

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- oscar64
