From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaziPlugins.keep-preferences: init at 0-unstable-2026-05-15
Date: Fri, 15 May 2026 11:03:13 +0000
Message-ID: <520393.c4459207062@nixpkgs.nixlore.dev>
In-Reply-To: <520393@nixpkgs.nixlore.dev>
References: <520393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520393#issuecomment-4459207062
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520393`
Commit: [`b7ac72d38f2685285999e3cfbb7b3dcb1ca7dfe2`](https://github.com/NixOS/nixpkgs/commit/b7ac72d38f2685285999e3cfbb7b3dcb1ca7dfe2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b7ac72d38f2685285999e3cfbb7b3dcb1ca7dfe2..pull/520393/head))
Merge: [`bc2c0e0488283f822668c0c3073c9139281ac978`](https://github.com/NixOS/nixpkgs/commit/bc2c0e0488283f822668c0c3073c9139281ac978)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/25914225655

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520393-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/m6jap9l7v0n31jf48a5wpm9hq4di35fb-keep-preferences.yazi-0-unstable-2026-05-15
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520393-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/cnzyimrzy98h71fmq0z4wgilqj1994iq-keep-preferences.yazi-0-unstable-2026-05-15
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520393-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/4s8wb3qwbqv37p3z0bgyr11rsfhi1nn8-keep-preferences.yazi-0-unstable-2026-05-15
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520393-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/r2bnqj6vxv97ndci4i8gl7zh9y1wk3il-keep-preferences.yazi-0-unstable-2026-05-15
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yaziPlugins.keep-preferences

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yaziPlugins.keep-preferences

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- yaziPlugins.keep-preferences

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- yaziPlugins.keep-preferences
