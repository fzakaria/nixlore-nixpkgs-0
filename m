From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darkstat: 3.0.721 -> 3.0.722
Date: Tue, 21 Apr 2026 17:30:04 +0000
Message-ID: <512143.c4290551170@nixpkgs.nixlore.dev>
In-Reply-To: <512143@nixpkgs.nixlore.dev>
References: <512143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512143#issuecomment-4290551170
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512143`
Commit: [`2dc5ad0227c3d074bfa1dbeb5a7d27d18adbe1ec`](https://github.com/NixOS/nixpkgs/commit/2dc5ad0227c3d074bfa1dbeb5a7d27d18adbe1ec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2dc5ad0227c3d074bfa1dbeb5a7d27d18adbe1ec..pull/512143/head))
Merge: [`dafb009d4b511bd4ede990efb5d7c17639310392`](https://github.com/NixOS/nixpkgs/commit/dafb009d4b511bd4ede990efb5d7c17639310392)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/24736483004

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512143-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/1arcxqsqwsrggx8mc078g30whgb4hd34-darkstat-3.0.722
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512143-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/1smfm494gdmaiyqkc91cmrbrlzm01fnb-darkstat-3.0.722
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-512143-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/vjf1lzdc0rbd1wxklxs65yc6bgjjayb3-darkstat-3.0.722
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-512143-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/iq7myshm2pdf0085bm0vqvxkz2v9hc8k-darkstat-3.0.722
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- darkstat

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- darkstat

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- darkstat

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- darkstat
