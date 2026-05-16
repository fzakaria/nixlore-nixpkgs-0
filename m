From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] updatecli: 0.116.3 -> 0.117.0
Date: Sat, 16 May 2026 08:49:36 +0000
Message-ID: <520614.c4466381527@nixpkgs.nixlore.dev>
In-Reply-To: <520614@nixpkgs.nixlore.dev>
References: <520614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520614#issuecomment-4466381527
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520614`
Commit: [`d79b3e4dceaf42c99779032c8a6d6f5b03e506c2`](https://github.com/NixOS/nixpkgs/commit/d79b3e4dceaf42c99779032c8a6d6f5b03e506c2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d79b3e4dceaf42c99779032c8a6d6f5b03e506c2..pull/520614/head))
Merge: [`01798a8fb44412ca9d9dfc491c3591ee6024d5a8`](https://github.com/NixOS/nixpkgs/commit/01798a8fb44412ca9d9dfc491c3591ee6024d5a8)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25957393006

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520614-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/0gp192wlh6fwmdb8qc02nywkgvlckdca-updatecli-0.117.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520614-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/kqmsz7pwbn97s3fcdg1mld1cskrjs38y-updatecli-0.117.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520614-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/dfkim4lhi61mwyjjishr7jx2pa8j9klw-updatecli-0.117.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520614-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/p2zqs964nkjg1n5blb9gsdk5d6xdw6lj-updatecli-0.117.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- updatecli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- updatecli

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- updatecli

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- updatecli
