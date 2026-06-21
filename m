From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] detect-it-easy: 3.10 -> 3.21
Date: Sun, 21 Jun 2026 18:00:06 +0000
Message-ID: <533971.c4762823195@nixpkgs.nixlore.dev>
In-Reply-To: <533971@nixpkgs.nixlore.dev>
References: <533971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533971#issuecomment-4762823195
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 533971`
Commit: [`3bce6363b6ca38862251c4ce4499b0cca2356c6f`](https://github.com/NixOS/nixpkgs/commit/3bce6363b6ca38862251c4ce4499b0cca2356c6f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3bce6363b6ca38862251c4ce4499b0cca2356c6f..pull/533971/head))
Merge: [`9421101ab77bc2596f06e9272a6cd38d0eba49a2`](https://github.com/NixOS/nixpkgs/commit/9421101ab77bc2596f06e9272a6cd38d0eba49a2)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/27912034850

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-533971-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/4jsbxnl5lh5jyj6hlcfx0hkqb7ghp5k1-detect-it-easy-3.21
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-533971-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/k4h83clsca87s79q54hms1vpdff86lff-detect-it-easy-3.21
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- detect-it-easy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- detect-it-easy

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
