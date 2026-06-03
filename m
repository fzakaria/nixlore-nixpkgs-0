From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaziPlugins.easyjump: init at 2.0.0
Date: Wed, 03 Jun 2026 04:29:08 +0000
Message-ID: <527285.c4609068330@nixpkgs.nixlore.dev>
In-Reply-To: <527285@nixpkgs.nixlore.dev>
References: <527285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527285#issuecomment-4609068330
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 527285`
Commit: [`42f976700d06612ba5ee3d48ec5511a654006fb5`](https://github.com/NixOS/nixpkgs/commit/42f976700d06612ba5ee3d48ec5511a654006fb5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/42f976700d06612ba5ee3d48ec5511a654006fb5..pull/527285/head))
Merge: [`6aefd7101cfa9b1730ef9248a29fd64009ccf982`](https://github.com/NixOS/nixpkgs/commit/6aefd7101cfa9b1730ef9248a29fd64009ccf982)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/26863604391

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-527285-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/kkn94zskmz7mavi80yyvj6zvmvbgssk1-easyjump.yazi-2.0.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-527285-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/w0fwpyvp9p6fxvfh884g107djm4fdvi9-easyjump.yazi-2.0.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-527285-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/1bjwra0qnnhb12b50qmyxb4j780xzrr1-easyjump.yazi-2.0.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-527285-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/bgx35z4qac3378xy7wxzjmgkmn28lm3a-easyjump.yazi-2.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yaziPlugins.easyjump

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yaziPlugins.easyjump

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- yaziPlugins.easyjump

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- yaziPlugins.easyjump
