From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_yaziPlugins.toggle-pane:_0-unstable-2026-05-07_?= =?utf-8?q?=E2=86=92_0-unstable-2026-06-26?=
Date: Sat, 27 Jun 2026 06:33:39 +0000
Message-ID: <535909.c4815664902@nixpkgs.nixlore.dev>
In-Reply-To: <535909@nixpkgs.nixlore.dev>
References: <535909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535909#issuecomment-4815664902
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`620301f`](https://github.com/Defelo/nixpkgs-review-gha/commit/620301f0c7cab80fc75b3bd4ac8e05d5c8e1d561))

Command: `nixpkgs-review pr 535909`
Commit: [`956f005a7e2cb62b82021f592c9a7c3957514af3`](https://github.com/NixOS/nixpkgs/commit/956f005a7e2cb62b82021f592c9a7c3957514af3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/956f005a7e2cb62b82021f592c9a7c3957514af3..pull/535909/head))
Merge: [`ce359a653d8a109cc2541257c7f5b7979c0740f6`](https://github.com/NixOS/nixpkgs/commit/ce359a653d8a109cc2541257c7f5b7979c0740f6)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/28281218119/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/gxlhvsk82d1m6vw98p7al9l5nry6z8wv-toggle-pane.yazi-0-unstable-2026-06-26
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/hspbhs1f0j2acvniipdly79fmz43nx8g-toggle-pane.yazi-0-unstable-2026-06-26
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/2l2n2n4xvbrg2hx6zvk7q0gyx5v8p789-toggle-pane.yazi-0-unstable-2026-06-26
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yaziPlugins.toggle-pane

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yaziPlugins.toggle-pane

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- yaziPlugins.toggle-pane
