From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kapow: 1.5.10 -> 1.7.0
Date: Thu, 30 Apr 2026 21:01:32 +0000
Message-ID: <514157.c4356128064@nixpkgs.nixlore.dev>
In-Reply-To: <514157@nixpkgs.nixlore.dev>
References: <514157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514157#issuecomment-4356128064
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 514157`
Commit: [`e6eb3fe8f938cc25727cbb845814b4ca262d1951`](https://github.com/NixOS/nixpkgs/commit/e6eb3fe8f938cc25727cbb845814b4ca262d1951) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e6eb3fe8f938cc25727cbb845814b4ca262d1951..pull/514157/head))
Merge: [`29f4b8c93dfb6c9f1597b6a9017de61b971bd138`](https://github.com/NixOS/nixpkgs/commit/29f4b8c93dfb6c9f1597b6a9017de61b971bd138)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25188959058

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-514157-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/x3g9m9v7c4d47iibi9l2h1mfxwzs4i2v-kapow-1.7.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-514157-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/x0i07pfsbnaprs1iadyfwc9fzm3dvdiz-kapow-1.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kapow

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kapow

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
