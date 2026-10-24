From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seadrive-gui: 3.0.26 -> 3.0.27
Date: Sat, 24 Oct 2026 23:55:42 +0000
Message-ID: <577527.c6391120388@nixpkgs.nixlore.dev>
In-Reply-To: <577527@nixpkgs.nixlore.dev>
References: <577527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577527#issuecomment-6391120388
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577527`
Commit: [`d01248ad6fdfc8962f048d8c0e7191ec683b365e`](https://github.com/NixOS/nixpkgs/commit/d01248ad6fdfc8962f048d8c0e7191ec683b365e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d01248ad6fdfc8962f048d8c0e7191ec683b365e..pull/577527/head))
Merge: [`61b96ee07f1ae090810d44f4d780d06ae874da15`](https://github.com/NixOS/nixpkgs/commit/61b96ee07f1ae090810d44f4d780d06ae874da15)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40144384610/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z0zh7cl36gs4nwfgqi5q4fy809ahd0fr-seadrive-gui-3.0.27
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1gp233h56zir8286a10al3622d7jgk5b-seadrive-gui-3.0.27
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- seadrive-gui

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- seadrive-gui
