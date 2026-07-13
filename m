From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_yaziPlugins.projects:_0-unstable-2026-05-30_?= =?utf-8?q?=E2=86=92_0-unstable-2026-07-11?=
Date: Mon, 13 Jul 2026 19:24:41 +0000
Message-ID: <541517.c4961751963@nixpkgs.nixlore.dev>
In-Reply-To: <541517@nixpkgs.nixlore.dev>
References: <541517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541517#issuecomment-4961751963
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 541517`
Commit: [`e52db9ba4db2a229b862f277fd2ef90923b359b2`](https://github.com/NixOS/nixpkgs/commit/e52db9ba4db2a229b862f277fd2ef90923b359b2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e52db9ba4db2a229b862f277fd2ef90923b359b2..pull/541517/head))
Merge: [`ab935bacc87df9598985152265e12c52bd0bff14`](https://github.com/NixOS/nixpkgs/commit/ab935bacc87df9598985152265e12c52bd0bff14)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/29278039183/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/rc11v4s99a0l9h5agi5f0z11k40r0kjm-projects.yazi-0-unstable-2026-07-11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/43wbb3rfqq0knf8m9jchrwlz85r9qw7v-projects.yazi-0-unstable-2026-07-11
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/25ca6xda0vna6gl6h2vbpq18hh8rimf9-projects.yazi-0-unstable-2026-07-11
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yaziPlugins.projects

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yaziPlugins.projects

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- yaziPlugins.projects
