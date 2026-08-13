From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure-mcp-light: init at 0.2.2
Date: Thu, 13 Aug 2026 12:48:19 +0000
Message-ID: <538716.c5280615893@nixpkgs.nixlore.dev>
In-Reply-To: <538716@nixpkgs.nixlore.dev>
References: <538716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538716#issuecomment-5280615893
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#538716](https://github.com/NixOS/nixpkgs/pull/538716)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0c3b2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/0c3b2c34e40b9c6d98791e1667b4b7d90a63cd79))

Command: `nixpkgs-review pr 538716`
Commit: [`b7e4030c57077624911196895bcf49e88d0d6a73`](https://github.com/NixOS/nixpkgs/commit/b7e4030c57077624911196895bcf49e88d0d6a73) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b7e4030c57077624911196895bcf49e88d0d6a73..pull/538716/head))
Merge: [`4741c26af320ba92ddc45911b24d83292f2b8407`](https://github.com/NixOS/nixpkgs/commit/4741c26af320ba92ddc45911b24d83292f2b8407)

Logs: https://github.com/ShowhyT/nixpkgs-review-gha/actions/runs/31700853983/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/gmfi1r37zki52pq3x909jsy7c9rnd35v-clojure-mcp-light-0.2.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/h725dk8da6plhqq36c988m7n8kwv8jy6-clojure-mcp-light-0.2.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/68iv81sbjf4jkvybmnys0jnq74vx0hb8-clojure-mcp-light-0.2.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- clojure-mcp-light

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- clojure-mcp-light

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- clojure-mcp-light
