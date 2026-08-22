From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zennotes-desktop: 2.31.0 -> 2.35.0, electron 41 -> 42
Date: Sat, 22 Aug 2026 16:22:13 +0000
Message-ID: <555166.c5381394504@nixpkgs.nixlore.dev>
In-Reply-To: <555166@nixpkgs.nixlore.dev>
References: <555166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555166#issuecomment-5381394504
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#555166](https://github.com/NixOS/nixpkgs/pull/555166)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0ab82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0ab82d778a1d560a28162740e63d23dad3e546c))

Command: `nixpkgs-review pr 555166`
Commit: [`fe1adbe6cf953f1dc38efead4f0e79ac77bac53c`](https://github.com/NixOS/nixpkgs/commit/fe1adbe6cf953f1dc38efead4f0e79ac77bac53c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fe1adbe6cf953f1dc38efead4f0e79ac77bac53c..pull/555166/head))
Merge: [`f94ff843a54e9a1ac36335a79ced4c965b86f57b`](https://github.com/NixOS/nixpkgs/commit/f94ff843a54e9a1ac36335a79ced4c965b86f57b)

Logs: https://github.com/ShowhyT/nixpkgs-review-gha/actions/runs/32584222343/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/7kvbmsq38rjmix3sgpqp70b7n698apjp-zennotes-desktop-2.35.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/cr79vriq1nl44iv2qpdcxa9yypafgqjz-zennotes-desktop-2.35.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/0vb4fv3hgfsvana61bfvrvjjy6mvl713-zennotes-desktop-2.35.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zennotes-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zennotes-desktop

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- zennotes-desktop
