From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flare: 1.14 -> 1.15
Date: Sun, 17 May 2026 10:26:08 +0000
Message-ID: <521209.c4470289670@nixpkgs.nixlore.dev>
In-Reply-To: <521209@nixpkgs.nixlore.dev>
References: <521209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521209#issuecomment-4470289670
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521209`
Commit: [`1cc50e7d13263c4b4cdc6f0df5f84c22d2d8d85b`](https://github.com/NixOS/nixpkgs/commit/1cc50e7d13263c4b4cdc6f0df5f84c22d2d8d85b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1cc50e7d13263c4b4cdc6f0df5f84c22d2d8d85b..pull/521209/head))
Merge: [`4682d0693416195a5d07d647f182d2dd8f2df7d9`](https://github.com/NixOS/nixpkgs/commit/4682d0693416195a5d07d647f182d2dd8f2df7d9)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25988121471

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521209-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/706a99k7msz6amn6mzmc85j0jc8m8jgf-flare-1.15
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521209-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/6lmkqd23ykb3lc76f1dh9ybd79apyp3j-flare-1.15
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521209-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/mr007v0wnmlcgfx05jllks96kyhqdni4-flare-1.15
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521209-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/zy3h5wcxwbj7qk09xl3fyxa0y830gy0j-flare-1.15
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- flare

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- flare

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- flare

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- flare
