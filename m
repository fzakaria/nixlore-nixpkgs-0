From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lc0: 0.31.2 -> 0.32.1
Date: Fri, 08 May 2026 21:30:01 +0000
Message-ID: <518190.c4410011507@nixpkgs.nixlore.dev>
In-Reply-To: <518190@nixpkgs.nixlore.dev>
References: <518190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518190#issuecomment-4410011507
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518190`
Commit: [`63b5d39440b087498fa511697165bcf7d534c164`](https://github.com/NixOS/nixpkgs/commit/63b5d39440b087498fa511697165bcf7d534c164) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/63b5d39440b087498fa511697165bcf7d534c164..pull/518190/head))
Merge: [`a385fc8d0d36cc137e2d515b8d14ee1ad0f9381d`](https://github.com/NixOS/nixpkgs/commit/a385fc8d0d36cc137e2d515b8d14ee1ad0f9381d)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25580195490

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518190-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/c894xwdxvajp446cnwy3sagf2yfs7q1c-lc0-0.32.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518190-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/v7ac2pxliaflxn52k5g0h000bzhfacyp-lc0-0.32.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lc0

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lc0

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
