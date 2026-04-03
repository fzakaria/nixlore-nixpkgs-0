From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nhost-cli: 1.31.3 -> 1.42.1
Date: Fri, 03 Apr 2026 14:53:08 +0000
Message-ID: <505710.c4183802887@nixpkgs.nixlore.dev>
In-Reply-To: <505710@nixpkgs.nixlore.dev>
References: <505710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505710#issuecomment-4183802887
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 505710`
Commit: [`90f0af71f27f3baa60054a1a4e23782754dffb9d`](https://github.com/NixOS/nixpkgs/commit/90f0af71f27f3baa60054a1a4e23782754dffb9d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/90f0af71f27f3baa60054a1a4e23782754dffb9d..pull/505710/head))
Merge: [`ec96fe32368dee0c11ff46abfce62f2b421a6587`](https://github.com/NixOS/nixpkgs/commit/ec96fe32368dee0c11ff46abfce62f2b421a6587)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/23950023257

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-505710-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/95yvcg279f5774cq87pi8nh0v7dgcrz6-nhost-cli-1.42.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-505710-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/wninzp10vvsjw7lha6n64ik51mag160z-nhost-cli-1.42.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-505710-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/hhnjwzg6acj82b742kjpha88m0sc7lfq-nhost-cli-1.42.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-505710-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/y3rrz9w6dk2vkc1n656cczqxwbr2njqw-nhost-cli-1.42.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nhost-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nhost-cli

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- nhost-cli

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- nhost-cli
