From: "MCSeekeri" <MCSeekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gephgui-wry: 5.7.1 -> 5.7.2
Date: Wed, 24 Jun 2026 05:59:53 +0000
Message-ID: <534818.c4786335669@nixpkgs.nixlore.dev>
In-Reply-To: <534818@nixpkgs.nixlore.dev>
References: <534818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534818#issuecomment-4786335669
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 534818`
Commit: [`effa6972ac44b7c4df584133ea15ca3e74b92398`](https://github.com/NixOS/nixpkgs/commit/effa6972ac44b7c4df584133ea15ca3e74b92398) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/effa6972ac44b7c4df584133ea15ca3e74b92398..pull/534818/head))
Merge: [`9e0ecc80f217c470c204c7f4aafe6f11026103f1`](https://github.com/NixOS/nixpkgs/commit/9e0ecc80f217c470c204c7f4aafe6f11026103f1)

Logs: https://github.com/MCSeekeri/nixpkgs-review-gha/actions/runs/28077494366

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-534818-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://naomi.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  naomi.cachix.org-1:hxey2ZitN/9pXiP9hPiZfCI+jzd4jJiaTzJQZIfaj9o=
  ' \
  /nix/store/9dqh5xjjww0ws3qb2s3jhnwsd4klwp7g-gephgui-wry-5.7.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-534818-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://naomi.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  naomi.cachix.org-1:hxey2ZitN/9pXiP9hPiZfCI+jzd4jJiaTzJQZIfaj9o=
  ' \
  /nix/store/dij0ifa5g5z05bjcw7jw6499xay5k31q-gephgui-wry-5.7.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-534818-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://naomi.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  naomi.cachix.org-1:hxey2ZitN/9pXiP9hPiZfCI+jzd4jJiaTzJQZIfaj9o=
  ' \
  /nix/store/7nb5hinmbd80314mvdijx880j84y9d63-gephgui-wry-5.7.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-534818-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://naomi.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  naomi.cachix.org-1:hxey2ZitN/9pXiP9hPiZfCI+jzd4jJiaTzJQZIfaj9o=
  ' \
  /nix/store/294648qvrp8clv1x636r4z15z3163bi6-gephgui-wry-5.7.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gephgui-wry

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gephgui-wry

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- gephgui-wry

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- gephgui-wry
