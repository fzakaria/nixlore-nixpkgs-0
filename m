From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hddfancontrol: 2.0.6 -> 2.1.1
Date: Fri, 15 May 2026 18:20:37 +0000
Message-ID: <520578.c4462196127@nixpkgs.nixlore.dev>
In-Reply-To: <520578@nixpkgs.nixlore.dev>
References: <520578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520578#issuecomment-4462196127
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520578`
Commit: [`005a384769b541f10a96b514ca30c0a61a7425b2`](https://github.com/NixOS/nixpkgs/commit/005a384769b541f10a96b514ca30c0a61a7425b2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/005a384769b541f10a96b514ca30c0a61a7425b2..pull/520578/head))
Merge: [`cdeb24acda1f4db876509e9cf334cc4d4b288543`](https://github.com/NixOS/nixpkgs/commit/cdeb24acda1f4db876509e9cf334cc4d4b288543)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25933874643

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520578-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/v07digm05l1qgz77i0myv9lgi8gh4bss-hddfancontrol-2.1.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520578-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/335y2rrjcsv6c8f0giq7kcxznln2pdp9-hddfancontrol-2.1.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hddfancontrol

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hddfancontrol

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
