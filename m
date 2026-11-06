From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixodbcDrivers.duckdb: 2.0.0.0 -> 2.0.1.0
Date: Fri, 06 Nov 2026 04:26:29 +0000
Message-ID: <582574.c6676875278@nixpkgs.nixlore.dev>
In-Reply-To: <582574@nixpkgs.nixlore.dev>
References: <582574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582574#issuecomment-6676875278
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 582574`
Commit: [`1ad4289cbd9730cf044e0c0911b29ab8dde4cac5`](https://github.com/NixOS/nixpkgs/commit/1ad4289cbd9730cf044e0c0911b29ab8dde4cac5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1ad4289cbd9730cf044e0c0911b29ab8dde4cac5..pull/582574/head))
Merge: [`ab7b5d30bf7e7484804fc66c7c5c2485738c32eb`](https://github.com/NixOS/nixpkgs/commit/ab7b5d30bf7e7484804fc66c7c5c2485738c32eb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42160807349/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1dd7zlr7q596r9zg90czlh7bq94ph2cz-duckdb-odbc-2.0.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bqyp81n64dkfhglgsb1f49c4nfiwcgab-duckdb-odbc-2.0.0.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6kq4r46qpz3hjh5w7zvbz94yc35sxf4a-duckdb-odbc-2.0.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- duckdb-odbc (unixodbcDrivers.duckdb)

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- duckdb-odbc (unixodbcDrivers.duckdb)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- duckdb-odbc (unixodbcDrivers.duckdb)
