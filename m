From: "VlaDexa" <VlaDexa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] element-desktop: use electron-builder, update to electron_39, update license
Date: Sun, 11 Jan 2026 17:18:55 +0000
Message-ID: <474644.c3735092869@nixpkgs.nixlore.dev>
In-Reply-To: <474644@nixpkgs.nixlore.dev>
References: <474644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474644#issuecomment-3735092869
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 474644`
Commit: [`997a2e73dad84a3cb3bae9ba9aa8eebdc9d3161e`](https://github.com/NixOS/nixpkgs/commit/997a2e73dad84a3cb3bae9ba9aa8eebdc9d3161e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/997a2e73dad84a3cb3bae9ba9aa8eebdc9d3161e..pull/474644/head))
Merge: [`3a392d1e68c11897778e47df2f95b6d8f7393d81`](https://github.com/NixOS/nixpkgs/commit/3a392d1e68c11897778e47df2f95b6d8f7393d81)

Logs: https://github.com/VlaDexa/nixpkgs-review-gha/actions/runs/20898737075

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-474644-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/dii4l2j9afqkbabjhn0h6l2n78wc180i-element-desktop-1.12.7
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-474644-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/sy9n95wad1yy1lm9j711ra8h1l14kify-element-desktop-1.12.7
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-474644-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/nrl27bs4a46h1yn67mljkx4vssjz166q-element-desktop-1.12.7
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-474644-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/mqnwd93s2qd8kzl7p3816ccnk1gkjmpz-element-desktop-1.12.7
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
