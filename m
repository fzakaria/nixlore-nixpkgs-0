From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wizer: 10.0.0 -> 11.0.3
Date: Sat, 23 May 2026 19:43:21 +0000
Message-ID: <523440.c4526357754@nixpkgs.nixlore.dev>
In-Reply-To: <523440@nixpkgs.nixlore.dev>
References: <523440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523440#issuecomment-4526357754
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523440`
Commit: [`85520ce660d848520ee77ac6db2e2a09917fab2d`](https://github.com/NixOS/nixpkgs/commit/85520ce660d848520ee77ac6db2e2a09917fab2d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/85520ce660d848520ee77ac6db2e2a09917fab2d..pull/523440/head))
Merge: [`08de30efbada6f11e7c14daa6ecd6fa900bf5670`](https://github.com/NixOS/nixpkgs/commit/08de30efbada6f11e7c14daa6ecd6fa900bf5670)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26341609915

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523440-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/nbk5q0sz4bva82my50cbcm93prjfdh5k-wizer-11.0.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523440-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/xf9am1x9d2k7i5msv274zwbqval626kd-wizer-11.0.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-523440-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/wm09kd6wwagzs4xzkcgr8gcx88fij9cj-wizer-11.0.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wizer

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wizer

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- wizer
