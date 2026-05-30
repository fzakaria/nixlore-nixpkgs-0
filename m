From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texmacs: 2.1.4 -> 2.1.5
Date: Sat, 30 May 2026 13:59:42 +0000
Message-ID: <519773.c4583031071@nixpkgs.nixlore.dev>
In-Reply-To: <519773@nixpkgs.nixlore.dev>
References: <519773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519773#issuecomment-4583031071
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#519773](https://github.com/NixOS/nixpkgs/pull/519773)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519773`
Commit: [`24422c37cd8da76edfa519165351b8ec4b0b3285`](https://github.com/NixOS/nixpkgs/commit/24422c37cd8da76edfa519165351b8ec4b0b3285) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/24422c37cd8da76edfa519165351b8ec4b0b3285..pull/519773/head))
Merge: [`4fc7c41919b7c025779f00c358c940a71513b654`](https://github.com/NixOS/nixpkgs/commit/4fc7c41919b7c025779f00c358c940a71513b654)

Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/26684802693

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-519773-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/k2m0ghhi6xwpwj9awz6pv3n6dyaslz5y-texmacs-2.1.5
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-519773-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/23gp5wdgrzpvvlpvr8n3b2lszn1qhgm3-texmacs-2.1.5
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-519773-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/8mzqd8ssqn82drrvr02iwq19fywk37iv-texmacs-2.1.5
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-519773-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/a41h1bykfq0jgb76mzkh38vmplpnh0ip-texmacs-2.1.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- texmacs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- texmacs

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- texmacs

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- texmacs
