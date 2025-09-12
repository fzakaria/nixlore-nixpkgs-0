From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jawiki-all-titles-in-ns0: 0-unstable-2025-08-01 -> 0-unstable-2025-09-01
Date: Fri, 12 Sep 2025 16:14:41 +0000
Message-ID: <442112.c3285904248@nixpkgs.nixlore.dev>
In-Reply-To: <442112@nixpkgs.nixlore.dev>
References: <442112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442112#issuecomment-3285904248
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 442112`
Commit: [`f62ab79f6edd679f9095682ec3437960d9f8393f`](https://github.com/NixOS/nixpkgs/commit/f62ab79f6edd679f9095682ec3437960d9f8393f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f62ab79f6edd679f9095682ec3437960d9f8393f..pull/442112/head))
Merge: [`505c6152c349530d2fe7bb920e5555159ab1e24c`](https://github.com/NixOS/nixpkgs/commit/505c6152c349530d2fe7bb920e5555159ab1e24c)

Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/17677556662

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-442112-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:dzOG75ufKKljdUzTbGDpTuBmup3/K5RDmr28jb0jHCg=
  ' \
  /nix/store/glddbsr3q7z15d2rc4510rq6ay2aa32v-fcitx5-mozc-2.30.5544.102 \
  /nix/store/aq2gf8n2ni7n4zq3ggvv9y949qd8jd41-mozc-2.30.5544.102
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-442112-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:dzOG75ufKKljdUzTbGDpTuBmup3/K5RDmr28jb0jHCg=
  ' \
  /nix/store/m8bpgk4i9hvfdqfl0xh5rn2cbrddkb9f-fcitx5-mozc-2.30.5544.102 \
  /nix/store/mhnd7rngknvdwbyqd1kzxnzajhh6kwvy-mozc-2.30.5544.102
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- fcitx5-mozc-ut
- mozc-ut (ibus-engines.mozc-ut)

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- fcitx5-mozc-ut
- mozc-ut (ibus-engines.mozc-ut)

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
