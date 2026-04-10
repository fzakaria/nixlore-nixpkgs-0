From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] topgrade: 17.2.0 -> 17.3.0
Date: Fri, 10 Apr 2026 17:33:45 +0000
Message-ID: <508642.c4225581775@nixpkgs.nixlore.dev>
In-Reply-To: <508642@nixpkgs.nixlore.dev>
References: <508642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508642#issuecomment-4225581775
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 508642`
Commit: [`dbfbe44b78ada489eb7b93fc0ad5cdc0224a85da`](https://github.com/NixOS/nixpkgs/commit/dbfbe44b78ada489eb7b93fc0ad5cdc0224a85da) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dbfbe44b78ada489eb7b93fc0ad5cdc0224a85da..pull/508642/head))
Merge: [`6b0a02ca6078f2534c8cebfb01d9adaca6eae982`](https://github.com/NixOS/nixpkgs/commit/6b0a02ca6078f2534c8cebfb01d9adaca6eae982)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/24255123459

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-508642-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/pmfqdd14ljlzlza304ajvy6c6k49y0lk-topgrade-17.3.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-508642-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/b01y080mnyap46aac9arv5jxr8kdgvnr-topgrade-17.3.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-508642-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/b7kssycissj3wnk4h7ky5qswmf582xi3-topgrade-17.3.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-508642-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/vznblxirdfixk3cd1rbzx3fy6b7jfxra-topgrade-17.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- topgrade

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- topgrade

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- topgrade

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- topgrade
