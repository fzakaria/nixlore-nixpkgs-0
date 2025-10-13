From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: 15.0.3 -> 15.2.2
Date: Mon, 13 Oct 2025 23:04:18 +0000
Message-ID: <451183.c3399347715@nixpkgs.nixlore.dev>
In-Reply-To: <451183@nixpkgs.nixlore.dev>
References: <451183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451183#issuecomment-3399347715
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 451183`
Commit: [`20f5dbaad2003ac5e5ed2592613aa29c0d45adab`](https://github.com/NixOS/nixpkgs/commit/20f5dbaad2003ac5e5ed2592613aa29c0d45adab) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/20f5dbaad2003ac5e5ed2592613aa29c0d45adab..pull/451183/head))
Merge: [`d7b3b03e21cf81cb134ee53ed76473493d1e277c`](https://github.com/NixOS/nixpkgs/commit/d7b3b03e21cf81cb134ee53ed76473493d1e277c)

Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/18470191337

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-451183-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  ' \
  /nix/store/akmmv113g851kkf0g956qqxpqzq4m6al-super-productivity-15.2.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-451183-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  ' \
  /nix/store/zngrx5bwh04pbvzb89fxqp6cnv18r9av-super-productivity-15.2.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-451183-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  ' \
  /nix/store/gch0pd1lvr0lh9dlrbakkvbfbcyfcgrp-super-productivity-15.2.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-451183-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  ' \
  /nix/store/nb73y8lakp2fxqlpbhan0wh0sllhn62w-super-productivity-15.2.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- super-productivity

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- super-productivity

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- super-productivity

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- super-productivity
