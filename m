From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_h2o:_2.3.0-rolling-2026-10-27_=E2=86=92_2.3.0-r?= =?utf-8?q?olling-2026-11-05?=
Date: Tue, 03 Nov 2026 06:39:11 +0000
Message-ID: <580353.c6597193291@nixpkgs.nixlore.dev>
In-Reply-To: <580353@nixpkgs.nixlore.dev>
References: <580353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580353#issuecomment-6597193291
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580353`
Commit: [`dbbc7c24deb00e71d6528c35f0f4550426f4e645`](https://github.com/NixOS/nixpkgs/commit/dbbc7c24deb00e71d6528c35f0f4550426f4e645) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dbbc7c24deb00e71d6528c35f0f4550426f4e645..pull/580353/head))
Merge: [`1c8bcfdd2ef98050bbc23d3b564570e29f0d0c29`](https://github.com/NixOS/nixpkgs/commit/1c8bcfdd2ef98050bbc23d3b564570e29f0d0c29)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41590755857/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/273f2mi9nyzapwa7i5mmdqq9j4m0ihza-h2o-2.3.0-rolling-2026-11-02-man \
  /nix/store/3hjs7s5g70322xx3pmzgvrj0ckvj4wv4-h2o-2.3.0-rolling-2026-11-02-dev \
  /nix/store/fwflhrs9kh3r8sq182y199r25w3kqgcf-h2o-2.3.0-rolling-2026-11-02 \
  /nix/store/gg6n5pp1xmljrqjb91aswn7x3x8phwj8-h2o-2.3.0-rolling-2026-11-02-lib
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yr4lbclywx9k8r2rw6m0334d371ac9i7-h2o-2.3.0-rolling-2026-11-02-dev \
  /nix/store/mc9pndhvfdnd0j9zrnh2g4iq7pxy2lbm-h2o-2.3.0-rolling-2026-11-02 \
  /nix/store/3fynxfwq71ldgxfcc9g8a43nbdl9d0m3-h2o-2.3.0-rolling-2026-11-02-man \
  /nix/store/56nfz4mkydgzs6hxs7dm7h57bi13c1km-h2o-2.3.0-rolling-2026-11-02-lib
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- h2o

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- h2o
