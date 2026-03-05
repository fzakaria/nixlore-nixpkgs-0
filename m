From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mise: 2026.2.20 -> 2026.3.3
Date: Thu, 05 Mar 2026 10:11:09 +0000
Message-ID: <496763.c4003929489@nixpkgs.nixlore.dev>
In-Reply-To: <496763@nixpkgs.nixlore.dev>
References: <496763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496763#issuecomment-4003929489
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 496763`
Commit: [`817e86963f1506021126ace8d9b2293e4904df4f`](https://github.com/NixOS/nixpkgs/commit/817e86963f1506021126ace8d9b2293e4904df4f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/817e86963f1506021126ace8d9b2293e4904df4f..pull/496763/head))
Merge: [`77f4287ba88ef174b4b1bf12d2050f950659c8f4`](https://github.com/NixOS/nixpkgs/commit/77f4287ba88ef174b4b1bf12d2050f950659c8f4)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/22710653327

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-496763-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/l87w4vrp33asnbxr4xiwwbsn03b32sxk-mise-2026.3.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-496763-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/rcnsqpqmw0hq8p27lwvr9dwq5rj32x6r-mise-2026.3.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-496763-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/a6khfv707xf92n0sxm8qvzlfbhdnwfbw-mise-2026.3.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-496763-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/fnh9gw1ghavwn3vxgm1w48diw1jza7pl-mise-2026.3.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mise

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mise

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- mise

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- mise
