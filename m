From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copacetic: 0.13.0 -> 0.14.0
Date: Wed, 13 May 2026 04:58:34 +0000
Message-ID: <519641.c4437453566@nixpkgs.nixlore.dev>
In-Reply-To: <519641@nixpkgs.nixlore.dev>
References: <519641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519641#issuecomment-4437453566
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519641`
Commit: [`4dedb49fcb4d6c0582cf1b98998695f84a2b67bf`](https://github.com/NixOS/nixpkgs/commit/4dedb49fcb4d6c0582cf1b98998695f84a2b67bf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4dedb49fcb4d6c0582cf1b98998695f84a2b67bf..pull/519641/head))
Merge: [`c55ae33579c6e4fd1409282bb47f3abf8017a49b`](https://github.com/NixOS/nixpkgs/commit/c55ae33579c6e4fd1409282bb47f3abf8017a49b)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25778886457

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-519641-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/arzg2dxxj7jf42nk46d5kzabk422vs0c-copacetic-0.14.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-519641-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/hija4k25j9qcakhx7smdfpdlcbrmz994-copacetic-0.14.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-519641-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/pkf35pws3d8w7vfhlq0q5xdhb31fkr6j-copacetic-0.14.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-519641-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/4pn3lylf8bpjp4b7wwwrcp75x43ah5ld-copacetic-0.14.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- copacetic

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- copacetic

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- copacetic

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- copacetic
