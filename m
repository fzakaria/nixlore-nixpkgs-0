From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prevail: 0.2.0 -> 0.2.6
Date: Sat, 05 Sep 2026 22:34:17 +0000
Message-ID: <560341.c5555243417@nixpkgs.nixlore.dev>
In-Reply-To: <560341@nixpkgs.nixlore.dev>
References: <560341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560341#issuecomment-5555243417
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#560341](https://github.com/NixOS/nixpkgs/pull/560341)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`00a1ae2`](https://github.com/Defelo/nixpkgs-review-gha/commit/00a1ae218166f61cbae1a21295bc11f602d8c7c3))

Command: `nixpkgs-review pr 560341`
Commit: [`07a9b5ebc4e02a37da018115634f37c5577b92c4`](https://github.com/NixOS/nixpkgs/commit/07a9b5ebc4e02a37da018115634f37c5577b92c4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/07a9b5ebc4e02a37da018115634f37c5577b92c4..pull/560341/head))
Merge: [`671b29e79706cc550a51578a0fc1389cb61ba701`](https://github.com/NixOS/nixpkgs/commit/671b29e79706cc550a51578a0fc1389cb61ba701)

Logs: https://github.com/ShowhyT/nixpkgs-review-gha/actions/runs/33995787428/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/y45w61ki7h6axk6ryqsddx1h9jy6ciqr-prevail-0.2.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/0is7x1iig280h0ds03qyhxb4wawbnbn8-prevail-0.2.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- prevail

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- prevail

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
