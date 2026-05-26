From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnatspec: 0.3.0 -> 0.3.3
Date: Tue, 26 May 2026 05:15:31 +0000
Message-ID: <522070.c4540358760@nixpkgs.nixlore.dev>
In-Reply-To: <522070@nixpkgs.nixlore.dev>
References: <522070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522070#issuecomment-4540358760
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522070`
Commit: [`2467b96f145cb7d228c141b09f913afa07ad2be2`](https://github.com/NixOS/nixpkgs/commit/2467b96f145cb7d228c141b09f913afa07ad2be2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2467b96f145cb7d228c141b09f913afa07ad2be2..pull/522070/head))
Merge: [`ffbf2e5de44fe507ec1665ddadaeda274a812055`](https://github.com/NixOS/nixpkgs/commit/ffbf2e5de44fe507ec1665ddadaeda274a812055)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26433469971

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522070-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/lgzk749qxwnwf14yx310qg9haynxx3na-libnatspec-0.3.3 \
  /nix/store/xw131k2bkc25c0msv7grzsr5phwh2xh2-unzip-6.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522070-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/c304312w3pdj23mf63n3jibyb015c9ab-libnatspec-0.3.3 \
  /nix/store/chr5lqgmmm5a2lyv50amcm3ibdqrjcfp-unzip-6.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-522070-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/5q1a0qwzmia995m67skyf6h09jc1ra42-libnatspec-0.3.3 \
  /nix/store/i68silk48sg55q0ilfb6fbvmhh52a113-unzip-6.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-522070-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/bs50wqa6yklrkzm8ah15p6567g3sackw-libnatspec-0.3.3 \
  /nix/store/m9j7bff7y3ldc5jdwh9674n1sj533q4x-unzip-6.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- libnatspec
- unzipNLS

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- libnatspec
- unzipNLS

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- libnatspec
- unzipNLS

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- libnatspec
- unzipNLS
