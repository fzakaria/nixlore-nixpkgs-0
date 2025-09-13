From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitify: 6.6.0 -> 6.8.0
Date: Sat, 13 Sep 2025 02:34:48 +0000
Message-ID: <442458.c3287394446@nixpkgs.nixlore.dev>
In-Reply-To: <442458@nixpkgs.nixlore.dev>
References: <442458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442458#issuecomment-3287394446
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 442458`
Commit: [`0f078f9059fb0e3ac7a1402926df32f2ae9b3380`](https://github.com/NixOS/nixpkgs/commit/0f078f9059fb0e3ac7a1402926df32f2ae9b3380) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0f078f9059fb0e3ac7a1402926df32f2ae9b3380..pull/442458/head))
Merge: [`c9d4f716ab0162a1aa0dc1fb4f6cb1a3b1ea3218`](https://github.com/NixOS/nixpkgs/commit/c9d4f716ab0162a1aa0dc1fb4f6cb1a3b1ea3218)

Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/17690461588

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-442458-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:dzOG75ufKKljdUzTbGDpTuBmup3/K5RDmr28jb0jHCg=
  ' \
  /nix/store/aic8fs933gxhjf2l0ib54jnsj3pkpp1d-gitify-6.8.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-442458-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:dzOG75ufKKljdUzTbGDpTuBmup3/K5RDmr28jb0jHCg=
  ' \
  /nix/store/mx2g1d63rcyj4ylj1zawhlin7y2sicwb-gitify-6.8.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-442458-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:dzOG75ufKKljdUzTbGDpTuBmup3/K5RDmr28jb0jHCg=
  ' \
  /nix/store/lf6l63464zmlws24sld8xnb2j8d4mg5d-gitify-6.8.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-442458-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:dzOG75ufKKljdUzTbGDpTuBmup3/K5RDmr28jb0jHCg=
  ' \
  /nix/store/m747h7y9zns2bi5p6r9gd6rk7l4h4jfk-gitify-6.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gitify

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gitify

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gitify

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gitify
