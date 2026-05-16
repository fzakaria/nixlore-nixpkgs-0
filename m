From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dummyhttp: 1.1.2 -> 1.1.3
Date: Sat, 16 May 2026 09:57:34 +0000
Message-ID: <513622.c4466522454@nixpkgs.nixlore.dev>
In-Reply-To: <513622@nixpkgs.nixlore.dev>
References: <513622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513622#issuecomment-4466522454
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513622`
Commit: [`99fb9c1bfca79f70d1fbda5b94049ef43306c9a4`](https://github.com/NixOS/nixpkgs/commit/99fb9c1bfca79f70d1fbda5b94049ef43306c9a4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/99fb9c1bfca79f70d1fbda5b94049ef43306c9a4..pull/513622/head))
Merge: [`9270e8a8a627a5a99a1c5f73c42745ca191a0612`](https://github.com/NixOS/nixpkgs/commit/9270e8a8a627a5a99a1c5f73c42745ca191a0612)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25958713960

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513622-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/676gf3nd46kikihw7xr1dm3470xaj67i-dummyhttp-1.1.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513622-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/xgyip7qyxf5bzl2zkzdjw3gblyiyjcdv-dummyhttp-1.1.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513622-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/hzja3w34ld8ad7q7gdrg79a674j3ngy1-dummyhttp-1.1.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513622-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/k6mzs58rvr1p80m7nlpsfhbxwjwxcvq9-dummyhttp-1.1.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dummyhttp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dummyhttp

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- dummyhttp

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- dummyhttp
