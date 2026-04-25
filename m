From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hexer: init 1.0.7
Date: Sat, 25 Apr 2026 21:20:33 +0000
Message-ID: <513472.c4320583160@nixpkgs.nixlore.dev>
In-Reply-To: <513472@nixpkgs.nixlore.dev>
References: <513472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513472#issuecomment-4320583160
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513472`
Commit: [`9f00504e213e24db632de0478ca75fda3d680d1c`](https://github.com/NixOS/nixpkgs/commit/9f00504e213e24db632de0478ca75fda3d680d1c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9f00504e213e24db632de0478ca75fda3d680d1c..pull/513472/head))
Merge: [`ea3f6eee1af0efade1025c0d19aeecc642740709`](https://github.com/NixOS/nixpkgs/commit/ea3f6eee1af0efade1025c0d19aeecc642740709)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/24940819888

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513472-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/30hc2pxm0pwfa72viavvki0vpkhykcb2-hexer-1.0.7
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513472-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/wl8yh3sy6b5fvp181inbrmc7mcc50nbh-hexer-1.0.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hexer

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hexer

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
