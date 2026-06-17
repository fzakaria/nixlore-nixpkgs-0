From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httrack: 3.49.6 -> 3.49.7
Date: Wed, 17 Jun 2026 05:53:39 +0000
Message-ID: <532538.c4726506585@nixpkgs.nixlore.dev>
In-Reply-To: <532538@nixpkgs.nixlore.dev>
References: <532538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532538#issuecomment-4726506585
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 532538`
Commit: [`9a40b5d2214fecaacf64f97b8d864121ea0ee557`](https://github.com/NixOS/nixpkgs/commit/9a40b5d2214fecaacf64f97b8d864121ea0ee557) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9a40b5d2214fecaacf64f97b8d864121ea0ee557..pull/532538/head))
Merge: [`b19593dfb8111b61e7c75ed72614841938ff23b6`](https://github.com/NixOS/nixpkgs/commit/b19593dfb8111b61e7c75ed72614841938ff23b6)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/27668467751

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-532538-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/g72mddzss0xnqq4wm48snh1017l8qf5z-httrack-3.49.7 \
  /nix/store/syy2lqfqv39pjpffn438055vlhr7a6kf-httraqt-1.4.11
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-532538-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/ppbqi6i520qfrk79h7k7ibvrvbarb7qf-httrack-3.49.7 \
  /nix/store/bjfh9mqhaa44q31xb5j3kc3r346afjqy-httraqt-1.4.11
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-532538-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/395i4z7bh80qgy58i7ai9pcwraj3zcic-httrack-3.49.7
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-532538-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/dkwx5cf6bv6lh3jnmi963zi6mcbnc4i7-httrack-3.49.7
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- httrack
- httraqt

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- httrack
- httraqt

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- httrack

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- httrack
