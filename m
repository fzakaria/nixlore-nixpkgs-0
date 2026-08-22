From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picgo: 3.0.1 -> 3.0.2, bump electron to v42
Date: Sat, 22 Aug 2026 20:12:47 +0000
Message-ID: <555490.c5382376513@nixpkgs.nixlore.dev>
In-Reply-To: <555490@nixpkgs.nixlore.dev>
References: <555490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555490#issuecomment-5382376513
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#555490](https://github.com/NixOS/nixpkgs/pull/555490)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b38d73c`](https://github.com/Defelo/nixpkgs-review-gha/commit/b38d73c4d81c470e3a08c805a2fc8bfc145c6257))

Command: `nixpkgs-review pr 555490`
Commit: [`3a993a1453b7aff1146fbd0f4a31befee881b5a3`](https://github.com/NixOS/nixpkgs/commit/3a993a1453b7aff1146fbd0f4a31befee881b5a3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3a993a1453b7aff1146fbd0f4a31befee881b5a3..pull/555490/head))
Merge: [`ef78a30477aa2381349b615ae7d5a104d030936c`](https://github.com/NixOS/nixpkgs/commit/ef78a30477aa2381349b615ae7d5a104d030936c)

Logs: https://github.com/ShowhyT/nixpkgs-review-gha/actions/runs/32595433330/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/190jngj675n663azny4mqd7k2ivkc9km-picgo-3.0.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/kw07c5ahqwjj1i95ydx98k5wapmvf36a-picgo-3.0.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- picgo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- picgo
