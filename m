From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyfetch: 2.0.5 -> 2.1.0
Date: Fri, 05 Jun 2026 23:28:10 +0000
Message-ID: <528619.c4636364566@nixpkgs.nixlore.dev>
In-Reply-To: <528619@nixpkgs.nixlore.dev>
References: <528619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528619#issuecomment-4636364566
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#528619](https://github.com/NixOS/nixpkgs/pull/528619)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528619`
Commit: [`887bd16a94340dd74a39f3cf859d1f006d4b64a6`](https://github.com/NixOS/nixpkgs/commit/887bd16a94340dd74a39f3cf859d1f006d4b64a6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/887bd16a94340dd74a39f3cf859d1f006d4b64a6..pull/528619/head))
Merge: [`6e9545a80b5cbb62faab72a30083e0bf6bba1f34`](https://github.com/NixOS/nixpkgs/commit/6e9545a80b5cbb62faab72a30083e0bf6bba1f34)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/27045019301

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-528619-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/ms12ajq335l94jwl9i2wdzzl1bj7a20b-hyfetch-2.1.0 \
  /nix/store/ql73l6vm2hlm91mb912l0lvwdr4ddjwf-hyfetch-2.1.0-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-528619-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/fab7lk2c8wpz0f02pwgaymm4dqnpmfmz-hyfetch-2.1.0 \
  /nix/store/bhfgl1ixlixxznfgd42njhav1gjsd74d-hyfetch-2.1.0-man
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-528619-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/4n94mlh6kw2plbvb823grgwal6x7r93c-hyfetch-2.1.0 \
  /nix/store/ar6q8shy1a1nbjsb3aycabv6qixqycv5-hyfetch-2.1.0-man
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-528619-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/1jk54k01yx0dkrqvrvli1mc4p2v45l1y-hyfetch-2.1.0 \
  /nix/store/mah4c0n3rprpdngkm3hqbwq597xwnmd1-hyfetch-2.1.0-man
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hyfetch

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hyfetch

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hyfetch

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hyfetch
