From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaziPlugins.allmytoes: init at 0-unstable-2025-11-22
Date: Sun, 14 Jun 2026 05:56:46 +0000
Message-ID: <531247.c4700859098@nixpkgs.nixlore.dev>
In-Reply-To: <531247@nixpkgs.nixlore.dev>
References: <531247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531247#issuecomment-4700859098
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531247`
Commit: [`c88d408f308e38d1698efb1b40b7b824978cc0fa`](https://github.com/NixOS/nixpkgs/commit/c88d408f308e38d1698efb1b40b7b824978cc0fa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c88d408f308e38d1698efb1b40b7b824978cc0fa..pull/531247/head))
Merge: [`82b84f1c108681e80472636916ac28f58d197ae4`](https://github.com/NixOS/nixpkgs/commit/82b84f1c108681e80472636916ac28f58d197ae4)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/27489962270/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/3nxqm78p4frsyh34w2zrpbmrh6kwbwd6-allmytoes.yazi-0-unstable-2025-11-22
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/lflp2ag2zab2wsbi8lf221081gfg2k2l-allmytoes.yazi-0-unstable-2025-11-22
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/hkv82kv5h7jd3r6ds0d4q8jkb96i0a90-allmytoes.yazi-0-unstable-2025-11-22
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yaziPlugins.allmytoes

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yaziPlugins.allmytoes

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- yaziPlugins.allmytoes
