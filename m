From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_yaziPlugins.vcs-files:_0-unstable-2026-06-18_?= =?utf-8?q?=E2=86=92_0-unstable-2026-07-26?=
Date: Tue, 28 Jul 2026 05:47:51 +0000
Message-ID: <546536.c5100449049@nixpkgs.nixlore.dev>
In-Reply-To: <546536@nixpkgs.nixlore.dev>
References: <546536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546536#issuecomment-5100449049
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 546536`
Commit: [`f01d301b698e1710bdfecbcb7f8756034bb2d965`](https://github.com/NixOS/nixpkgs/commit/f01d301b698e1710bdfecbcb7f8756034bb2d965) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f01d301b698e1710bdfecbcb7f8756034bb2d965..pull/546536/head))
Merge: [`dc6ce5fd0a0bc22c3b81e283bdd97b84f8a0e476`](https://github.com/NixOS/nixpkgs/commit/dc6ce5fd0a0bc22c3b81e283bdd97b84f8a0e476)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/30332485261/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/fni5s76cyp5fpbhl4x9b4x7ml37hx5ii-vcs-files.yazi-0-unstable-2026-07-26
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/vgcdq43jg872dal6wildwgqk2z2kxb2p-vcs-files.yazi-0-unstable-2026-07-26
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/blzf43wc9f32zbldsqwhfl751ij2qf03-vcs-files.yazi-0-unstable-2026-07-26
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yaziPlugins.vcs-files

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yaziPlugins.vcs-files

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- yaziPlugins.vcs-files
