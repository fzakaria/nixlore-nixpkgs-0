From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinycbor: 0.6.1 -> 7.0
Date: Fri, 24 Apr 2026 04:27:10 +0000
Message-ID: <512983.c4310582961@nixpkgs.nixlore.dev>
In-Reply-To: <512983@nixpkgs.nixlore.dev>
References: <512983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512983#issuecomment-4310582961
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512983`
Commit: [`08657abca5f5e69024ce45279f3fdb5c9887393f`](https://github.com/NixOS/nixpkgs/commit/08657abca5f5e69024ce45279f3fdb5c9887393f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/08657abca5f5e69024ce45279f3fdb5c9887393f..pull/512983/head))
Merge: [`25c0976b5b4ae5d1f985a273a7ebb3f64276989c`](https://github.com/NixOS/nixpkgs/commit/25c0976b5b4ae5d1f985a273a7ebb3f64276989c)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/24872026726

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512983-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/7ac52nmvlxpvc9icrg6jiwi3z6dja3kc-tinycbor-7.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512983-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/yk3vlslpz8b0xmyhxd04ssfaxmv499k5-tinycbor-7.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-512983-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/yd3lbk02h2rhacw0h9c8rnddw74pkz35-tinycbor-7.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-512983-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/y6ccx4mwwd22lw2yk9wn02nwhk1yrdyh-tinycbor-7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tinycbor

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tinycbor

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- tinycbor

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- tinycbor
