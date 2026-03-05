From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustic: 0.11.0 -> 0.11.1
Date: Thu, 05 Mar 2026 09:46:01 +0000
Message-ID: <496786.c4003775572@nixpkgs.nixlore.dev>
In-Reply-To: <496786@nixpkgs.nixlore.dev>
References: <496786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496786#issuecomment-4003775572
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 496786`
Commit: [`273a0d1f72dd105e736db8e15eee93c3727fa8a6`](https://github.com/NixOS/nixpkgs/commit/273a0d1f72dd105e736db8e15eee93c3727fa8a6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/273a0d1f72dd105e736db8e15eee93c3727fa8a6..pull/496786/head))
Merge: [`29ca056dc6a8962025923c2a3ba6f1d6448c170d`](https://github.com/NixOS/nixpkgs/commit/29ca056dc6a8962025923c2a3ba6f1d6448c170d)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/22710596706

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-496786-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/12nslw95ad3sha17fmsvv2xg000xkf3f-rustic-0.11.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-496786-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/dwj0yh2iypbcd31f4daq0vn7n8drn8id-rustic-0.11.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-496786-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/5z81407gziqhfxzycsjdqb81w4qai03g-rustic-0.11.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-496786-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/a62d3kgw1c2mpp57z42kd71jkimri8xx-rustic-0.11.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rustic

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rustic

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- rustic

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- rustic
