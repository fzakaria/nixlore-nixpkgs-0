From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: 14.4.1 -> 15.0.0
Date: Sat, 13 Sep 2025 02:35:57 +0000
Message-ID: <442498.c3287395128@nixpkgs.nixlore.dev>
In-Reply-To: <442498@nixpkgs.nixlore.dev>
References: <442498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442498#issuecomment-3287395128
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 442498`
Commit: [`d41ab9d14b8d9a524dbc3fbb57dec3415915c8e1`](https://github.com/NixOS/nixpkgs/commit/d41ab9d14b8d9a524dbc3fbb57dec3415915c8e1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d41ab9d14b8d9a524dbc3fbb57dec3415915c8e1..pull/442498/head))
Merge: [`3b6e9e4a13991b0ca62a5771d681a6a3be4efe2c`](https://github.com/NixOS/nixpkgs/commit/3b6e9e4a13991b0ca62a5771d681a6a3be4efe2c)

Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/17690457595

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-442498-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:dzOG75ufKKljdUzTbGDpTuBmup3/K5RDmr28jb0jHCg=
  ' \
  /nix/store/g6v1s8hgyvy4bq071bs0z7fhfxb0izn1-super-productivity-15.0.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-442498-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:dzOG75ufKKljdUzTbGDpTuBmup3/K5RDmr28jb0jHCg=
  ' \
  /nix/store/fkq1ixzr679rfbz990hnxy49kslfjn81-super-productivity-15.0.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-442498-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:dzOG75ufKKljdUzTbGDpTuBmup3/K5RDmr28jb0jHCg=
  ' \
  /nix/store/d96jxrr43zlfqgzgggdz01zsdg9a8i9j-super-productivity-15.0.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-442498-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:dzOG75ufKKljdUzTbGDpTuBmup3/K5RDmr28jb0jHCg=
  ' \
  /nix/store/g00n1r1xa5qq6qd65j6k31czj6kzxs7r-super-productivity-15.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- super-productivity

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- super-productivity

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- super-productivity

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- super-productivity
