From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_yaziPlugins.sudo:_0-unstable-2026-08-23_?= =?utf-8?q?=E2=86=92_0-unstable-2026-08-26?=
Date: Fri, 28 Aug 2026 02:57:14 +0000
Message-ID: <556994.c5447829419@nixpkgs.nixlore.dev>
In-Reply-To: <556994@nixpkgs.nixlore.dev>
References: <556994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556994#issuecomment-5447829419
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 556994`
Commit: [`53b4b7cce73ac5a84271f4ce9f7e5d3672ced1d2`](https://github.com/NixOS/nixpkgs/commit/53b4b7cce73ac5a84271f4ce9f7e5d3672ced1d2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/53b4b7cce73ac5a84271f4ce9f7e5d3672ced1d2..pull/556994/head))
Merge: [`90aec16fe597120b156e4bf3564b326b25afa4bc`](https://github.com/NixOS/nixpkgs/commit/90aec16fe597120b156e4bf3564b326b25afa4bc)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/33137287220/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/qmf1zf1camwbi0a4s633mlv7fxa1nqwy-sudo.yazi-0-unstable-2026-08-26
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/z8yflxdrrmr3zbvlz9xj26rkznkw66qw-sudo.yazi-0-unstable-2026-08-26
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/ank6bh23wkdqfpyldnk2zi062w00k8di-sudo.yazi-0-unstable-2026-08-26
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yaziPlugins.sudo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yaziPlugins.sudo

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- yaziPlugins.sudo
