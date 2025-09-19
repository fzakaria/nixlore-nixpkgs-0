From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-digital-rain: init at 0-unstable-2025-05-06
Date: Fri, 19 Sep 2025 22:12:47 +0000
Message-ID: <444452.c3313994586@nixpkgs.nixlore.dev>
In-Reply-To: <444452@nixpkgs.nixlore.dev>
References: <444452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444452#issuecomment-3313994586
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 444452`
Commit: [`1a396fa4c0d3402b022a21b64b03954de2a39e37`](https://github.com/NixOS/nixpkgs/commit/1a396fa4c0d3402b022a21b64b03954de2a39e37) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1a396fa4c0d3402b022a21b64b03954de2a39e37..pull/444452/head))
Merge: [`1d9dd19149d63e3025bae2a7ba83bdaa5aaacd02`](https://github.com/NixOS/nixpkgs/commit/1d9dd19149d63e3025bae2a7ba83bdaa5aaacd02)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/17870724686

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-444452-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3nbr8fj0j1kmlbbhzpcrs218lrs4fh92-matrix-0-unstable-2025-05-06
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-444452-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ds0zy53l170xdry6fz3fy7kkx0j00wbc-matrix-0-unstable-2025-05-06
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-444452-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2znj9ddfvvzkk716mhpx560sjmz3210h-matrix-0-unstable-2025-05-06
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-444452-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ln17955dqs54ykilx7v3sp5cyj8rxi8g-matrix-0-unstable-2025-05-06
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- matrix-digital-rain

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- matrix-digital-rain

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- matrix-digital-rain

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- matrix-digital-rain
