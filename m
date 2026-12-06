From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photoqt: 5.4.1 -> 5.5
Date: Sun, 06 Dec 2026 22:34:53 +0000
Message-ID: <598473.c7466259257@nixpkgs.nixlore.dev>
In-Reply-To: <598473@nixpkgs.nixlore.dev>
References: <598473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598473#issuecomment-7466259257
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 598473`
Commit: [`dc301c74d2ff703dcbf22a22c2d637bc7e70f56c`](https://github.com/NixOS/nixpkgs/commit/dc301c74d2ff703dcbf22a22c2d637bc7e70f56c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dc301c74d2ff703dcbf22a22c2d637bc7e70f56c..pull/598473/head))
Merge: [`d9c600c984d1334e05f46dacd44f42654451aca8`](https://github.com/NixOS/nixpkgs/commit/d9c600c984d1334e05f46dacd44f42654451aca8)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/47709284267/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/s50j28zbils7qfwxssx0ghmvfx8gbmd4-photoqt-5.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/lml1ahlh3vlxgxyv4jpql4d885r73j8w-photoqt-5.5
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- photoqt

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- photoqt

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
