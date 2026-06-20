From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bookworm: unstable-2022-01-09 -> unstable-2026-05-28
Date: Sat, 20 Jun 2026 21:00:27 +0000
Message-ID: <533735.c4759974031@nixpkgs.nixlore.dev>
In-Reply-To: <533735@nixpkgs.nixlore.dev>
References: <533735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533735#issuecomment-4759974031
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 533735`
Commit: [`3bf3de054cb685640a0fc09b17b2c6414a3a3052`](https://github.com/NixOS/nixpkgs/commit/3bf3de054cb685640a0fc09b17b2c6414a3a3052) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3bf3de054cb685640a0fc09b17b2c6414a3a3052..pull/533735/head))
Merge: [`372407a43f3e320f658b90e380b8825d372f7b91`](https://github.com/NixOS/nixpkgs/commit/372407a43f3e320f658b90e380b8825d372f7b91)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/27883608529

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-533735-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/rdjn3scz7xyv0gv88g9ncnls27b8pp5r-bookworm-unstable-2026-05-28
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-533735-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/725xdlh4v6198hz77nc0q005gsky94sc-bookworm-unstable-2026-05-28
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bookworm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bookworm

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
