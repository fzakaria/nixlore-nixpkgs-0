From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tplay: 0.6.3 -> 0.10.0
Date: Thu, 21 May 2026 16:28:45 +0000
Message-ID: <522710.c4510362964@nixpkgs.nixlore.dev>
In-Reply-To: <522710@nixpkgs.nixlore.dev>
References: <522710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522710#issuecomment-4510362964
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522710`
Commit: [`50d93625ef02cf05e10ea0971d08150120ef30be`](https://github.com/NixOS/nixpkgs/commit/50d93625ef02cf05e10ea0971d08150120ef30be) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/50d93625ef02cf05e10ea0971d08150120ef30be..pull/522710/head))
Merge: [`288d4fa8bf10d52a97404843654c7295932d668b`](https://github.com/NixOS/nixpkgs/commit/288d4fa8bf10d52a97404843654c7295932d668b)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26238500268

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522710-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/16n6dpnql2bppp0f1ykbp4hnnvdg9s7y-tplay-0.9.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522710-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/9s0dgq5xxabdbppv0mj8d2fasz44z3gz-tplay-0.9.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tplay

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tplay

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
