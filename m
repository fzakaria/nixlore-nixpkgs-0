From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqld: 0.24.32 -> 0.24.33
Date: Wed, 20 May 2026 06:00:09 +0000
Message-ID: <522146.c4494999751@nixpkgs.nixlore.dev>
In-Reply-To: <522146@nixpkgs.nixlore.dev>
References: <522146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522146#issuecomment-4494999751
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522146`
Commit: [`2b6d3b8127d5b19693bc13fd931115f531d1750a`](https://github.com/NixOS/nixpkgs/commit/2b6d3b8127d5b19693bc13fd931115f531d1750a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2b6d3b8127d5b19693bc13fd931115f531d1750a..pull/522146/head))
Merge: [`0d8d92f26627a76bb6a62ed1324a810e78644741`](https://github.com/NixOS/nixpkgs/commit/0d8d92f26627a76bb6a62ed1324a810e78644741)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26143707636

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522146-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/znck81zrz809zpqgczaiaksi1idi3bwc-sqld-0.24.33
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522146-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/ibf37jcaj38356dyi8lp8fzjl98q1zfq-sqld-0.24.33
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-522146-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/zrymrkinl12vffwlazknhcgm4j5kdl1b-sqld-0.24.33
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-522146-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/vmsrbf9wghp9zpl5vfqjddk6ynkdwc4v-sqld-0.24.33
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sqld

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sqld

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- sqld

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- sqld
