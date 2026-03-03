From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaziPlugins.gvfs: init at 0-unstable-2026-02-16
Date: Tue, 03 Mar 2026 02:42:35 +0000
Message-ID: <495929.c3988263963@nixpkgs.nixlore.dev>
In-Reply-To: <495929@nixpkgs.nixlore.dev>
References: <495929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495929#issuecomment-3988263963
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 495929`
Commit: [`7b01a5fea1bc2b97da07839373e3c7bb5d327f0d`](https://github.com/NixOS/nixpkgs/commit/7b01a5fea1bc2b97da07839373e3c7bb5d327f0d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7b01a5fea1bc2b97da07839373e3c7bb5d327f0d..pull/495929/head))
Merge: [`7e8cf5bc8196ce99ebe6a1712574725515afaeb2`](https://github.com/NixOS/nixpkgs/commit/7e8cf5bc8196ce99ebe6a1712574725515afaeb2)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/22605789555

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-495929-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/ks8n36wxmyld43xq2q7fa81vz4z6361q-gvfs.yazi-0-unstable-2026-02-16
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-495929-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/f5dpzkfckzl2170qlgnxcjpgs6dr588n-gvfs.yazi-0-unstable-2026-02-16
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yaziPlugins.gvfs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yaziPlugins.gvfs
