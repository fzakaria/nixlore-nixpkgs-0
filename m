From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balls: 5.4.0 -> 6.0.1
Date: Fri, 19 Jun 2026 14:07:19 +0000
Message-ID: <522956.c4752254672@nixpkgs.nixlore.dev>
In-Reply-To: <522956@nixpkgs.nixlore.dev>
References: <522956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522956#issuecomment-4752254672
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522956`
Commit: [`177bf4a38ba25d82f3e8b5b0d99cd82277f0a698`](https://github.com/NixOS/nixpkgs/commit/177bf4a38ba25d82f3e8b5b0d99cd82277f0a698) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/177bf4a38ba25d82f3e8b5b0d99cd82277f0a698..pull/522956/head))
Merge: [`70ff1bc2f7c08b291ee157f52c555adc9ec267c0`](https://github.com/NixOS/nixpkgs/commit/70ff1bc2f7c08b291ee157f52c555adc9ec267c0)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/27830262234

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522956-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/ls1ls71x3zj914qj38vz7hgysngqy61b-balls-6.0.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522956-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/0bhq38szfif0h03m09k4hz6a3d6xb8i7-balls-6.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- balls

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- balls

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
