From: "VlaDexa" <VlaDexa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] element-desktop: use electron-builder, update to electron_39, update license
Date: Wed, 14 Jan 2026 17:16:58 +0000
Message-ID: <474644.c3750654732@nixpkgs.nixlore.dev>
In-Reply-To: <474644@nixpkgs.nixlore.dev>
References: <474644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474644#issuecomment-3750654732
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 474644`
Commit: [`4b9156c64ee5fd76d8153308c57ef52d82b19a36`](https://github.com/NixOS/nixpkgs/commit/4b9156c64ee5fd76d8153308c57ef52d82b19a36) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4b9156c64ee5fd76d8153308c57ef52d82b19a36..pull/474644/head))
Merge: [`ed4e446e565fc4f1bb99a43ccf486544fa962cb2`](https://github.com/NixOS/nixpkgs/commit/ed4e446e565fc4f1bb99a43ccf486544fa962cb2)

Logs: https://github.com/VlaDexa/nixpkgs-review-gha/actions/runs/21002599260

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-474644-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/aqmkdlkzwcqb19p431y26gr0z1d5ilgr-element-desktop-1.12.7
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-474644-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/8l6fvihw270jblrrqgdl39a59kyrgc71-element-desktop-1.12.7
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-474644-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/8mnb7gifxpls8vmh452i1xcgkzxsmw89-element-desktop-1.12.7
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-474644-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/8hqkdswq985hillhjkf5zrlg17249jdy-element-desktop-1.12.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- element-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- element-desktop

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- element-desktop

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- element-desktop
