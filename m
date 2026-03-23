From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprgrass: 0.8.2-unstable-2025-10-08 -> 0.54.2
Date: Mon, 23 Mar 2026 20:16:14 +0000
Message-ID: <502329.c4113427299@nixpkgs.nixlore.dev>
In-Reply-To: <502329@nixpkgs.nixlore.dev>
References: <502329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502329#issuecomment-4113427299
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502329`
Commit: [`882dc7ce6757017d54df455de2c8bd2d8513c7ac`](https://github.com/NixOS/nixpkgs/commit/882dc7ce6757017d54df455de2c8bd2d8513c7ac) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/882dc7ce6757017d54df455de2c8bd2d8513c7ac..pull/502329/head))
Merge: [`527ca4e762d5b605cea9191f8d5e080d8f143dd4`](https://github.com/NixOS/nixpkgs/commit/527ca4e762d5b605cea9191f8d5e080d8f143dd4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23457910521

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502329-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z599zawzdrzgnqdblpspzi8yapwv596v-hyprgrass-0.54.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502329-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/myvagj0z68amsdla5szhb8y51547xfld-hyprgrass-0.54.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hyprlandPlugins.hyprgrass

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hyprlandPlugins.hyprgrass
