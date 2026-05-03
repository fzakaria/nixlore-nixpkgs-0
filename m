From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mystmd: 1.3.18 -> 1.8.3
Date: Sun, 03 May 2026 15:50:27 +0000
Message-ID: <511992.c4366556490@nixpkgs.nixlore.dev>
In-Reply-To: <511992@nixpkgs.nixlore.dev>
References: <511992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511992#issuecomment-4366556490
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511992`
Commit: [`29bd4475ae607ac6b3dbe534d5f34c44b038111e`](https://github.com/NixOS/nixpkgs/commit/29bd4475ae607ac6b3dbe534d5f34c44b038111e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/29bd4475ae607ac6b3dbe534d5f34c44b038111e..pull/511992/head))
Merge: [`33861c77ed34c160044a2895c4b71ee044eb5eb6`](https://github.com/NixOS/nixpkgs/commit/33861c77ed34c160044a2895c4b71ee044eb5eb6)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25282303551

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511992-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/845lnfnwjkjzgkb4zbgnkmywkz2xcdnn-mystmd-1.8.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511992-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/y9296kwisflhkbh7s0zqf6g80ywhac12-mystmd-1.8.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-511992-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/ngbnsg4wy6jggyshcf2pqap1fd6mzl5q-mystmd-1.8.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-511992-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/znzbkspa6si7w9kjw3ygij233y0lggy7-mystmd-1.8.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mystmd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mystmd

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- mystmd

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- mystmd
