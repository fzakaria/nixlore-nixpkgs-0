From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zennotes-desktop: 2.36.0 -> 2.39.0
Date: Mon, 24 Aug 2026 19:53:51 +0000
Message-ID: <556176.r5011958275@nixpkgs.nixlore.dev>
In-Reply-To: <556176@nixpkgs.nixlore.dev>
References: <556176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556176#pullrequestreview-5011958275
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## :white_check_mark: `nixpkgs-review` result for [#556176](https://github.com/NixOS/nixpkgs/pull/556176)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b38d73c`](https://github.com/Defelo/nixpkgs-review-gha/commit/b38d73c4d81c470e3a08c805a2fc8bfc145c6257))

Command: `nixpkgs-review pr 556176`
Commit: [`cbeaaf4ddac70f2f2ccef8940c8e248839764aca`](https://github.com/NixOS/nixpkgs/commit/cbeaaf4ddac70f2f2ccef8940c8e248839764aca) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cbeaaf4ddac70f2f2ccef8940c8e248839764aca..pull/556176/head))
Merge: [`026540a3dbcdf8b6757b42a08f1225075d0eceda`](https://github.com/NixOS/nixpkgs/commit/026540a3dbcdf8b6757b42a08f1225075d0eceda)

Logs: https://github.com/ShowhyT/nixpkgs-review-gha/actions/runs/32770273598/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/hvv3anmgfw9xfrrrgwhaqangd74fs5jw-zennotes-desktop-2.37.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/q1qap3r75lwgbc9rkisc2mq83jvcb7q2-zennotes-desktop-2.37.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/9wmjpxxfdknf27jj33070xp5a43rhyqz-zennotes-desktop-2.37.0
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

Reviewed-by: ShowhyT <ShowhyT@users.noreply.github.com>
