From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nav: 1.5.0 -> 1.5.2
Date: Sat, 16 May 2026 15:56:17 +0000
Message-ID: <520991.c4467337224@nixpkgs.nixlore.dev>
In-Reply-To: <520991@nixpkgs.nixlore.dev>
References: <520991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520991#issuecomment-4467337224
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520991`
Commit: [`1b8d3b18a1bccb73a92e7d8f3f4ba9fa7dee83e6`](https://github.com/NixOS/nixpkgs/commit/1b8d3b18a1bccb73a92e7d8f3f4ba9fa7dee83e6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1b8d3b18a1bccb73a92e7d8f3f4ba9fa7dee83e6..pull/520991/head))
Merge: [`db746bd70e9cacc5ef5de293cb06b1b7e00c069e`](https://github.com/NixOS/nixpkgs/commit/db746bd70e9cacc5ef5de293cb06b1b7e00c069e)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25966217119

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520991-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/ai7mhzblvr2znrwi56rnfb6my57f6fr6-nav-1.5.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520991-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/krwh0xfd77nh2dwnnn1a9w4i35nc6xva-nav-1.5.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nav

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nav

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
