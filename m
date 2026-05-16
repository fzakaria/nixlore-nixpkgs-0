From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pokefinder: 4.3.1 -> 4.3.2
Date: Sat, 16 May 2026 17:27:54 +0000
Message-ID: <520998.c4467611911@nixpkgs.nixlore.dev>
In-Reply-To: <520998@nixpkgs.nixlore.dev>
References: <520998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520998#issuecomment-4467611911
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520998`
Commit: [`0e4ba7d27b6bba08edb569615e978a921943d1eb`](https://github.com/NixOS/nixpkgs/commit/0e4ba7d27b6bba08edb569615e978a921943d1eb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0e4ba7d27b6bba08edb569615e978a921943d1eb..pull/520998/head))
Merge: [`75f21d01b0cf7b6d48bc3998ec0e2eb5777aefb1`](https://github.com/NixOS/nixpkgs/commit/75f21d01b0cf7b6d48bc3998ec0e2eb5777aefb1)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25968002931

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520998-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/58npya92jzkvwz4zw63b647ifgifgqla-pokefinder-4.3.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520998-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/2i0f1ypwvkmi3kfjbsdfkzrp3gbrmsp9-pokefinder-4.3.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520998-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/ja08aq74s5m7kbmirawk3x87hdvs65yp-pokefinder-4.3.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520998-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/kfmn9z9y1nxghd4rksq87lya5jll0skg-pokefinder-4.3.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pokefinder

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pokefinder

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- pokefinder

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- pokefinder
