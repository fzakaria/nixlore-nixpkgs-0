From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dippi: 4.2.0 -> 5.0.2
Date: Sun, 17 May 2026 07:12:47 +0000
Message-ID: <521174.c4469695903@nixpkgs.nixlore.dev>
In-Reply-To: <521174@nixpkgs.nixlore.dev>
References: <521174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521174#issuecomment-4469695903
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521174`
Commit: [`b59a7ac1dbc0f2736251f1b1307c9e3e82e64adb`](https://github.com/NixOS/nixpkgs/commit/b59a7ac1dbc0f2736251f1b1307c9e3e82e64adb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b59a7ac1dbc0f2736251f1b1307c9e3e82e64adb..pull/521174/head))
Merge: [`24964c1fec4d85ec54e0b360f71e8ec7a93f8788`](https://github.com/NixOS/nixpkgs/commit/24964c1fec4d85ec54e0b360f71e8ec7a93f8788)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25984241096

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521174-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/06a5dlvacg7p59hilymiv9gnb96y4685-dippi-5.0.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521174-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/f7mmz5i3fsn2c2q6rppsjjbklwmfk7jx-dippi-5.0.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dippi

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dippi

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
