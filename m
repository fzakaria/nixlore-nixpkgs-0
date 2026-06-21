From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] realm: 2.8.0 -> 2.9.4
Date: Sun, 21 Jun 2026 15:22:25 +0000
Message-ID: <533899.c4762419330@nixpkgs.nixlore.dev>
In-Reply-To: <533899@nixpkgs.nixlore.dev>
References: <533899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533899#issuecomment-4762419330
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 533899`
Commit: [`3a8eb19051d11e5401206aafa063e5f9325ea19d`](https://github.com/NixOS/nixpkgs/commit/3a8eb19051d11e5401206aafa063e5f9325ea19d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3a8eb19051d11e5401206aafa063e5f9325ea19d..pull/533899/head))
Merge: [`e332b8675356abafc189eb5393d6a66f6fad7c0e`](https://github.com/NixOS/nixpkgs/commit/e332b8675356abafc189eb5393d6a66f6fad7c0e)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/27908421143

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-533899-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/8hxq4bj18wbspc41qajxnxh59jbyc39b-realm-2.9.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-533899-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/v7nl09qa0hfd2v40rbj2z84bsglabjij-realm-2.9.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-533899-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/rlcras5v247np7yhc2jibp02wlj4ycbn-realm-2.9.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-533899-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/n5qwc550k6pz13jn9lr7v0l5fanhckyh-realm-2.9.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- realm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- realm

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- realm

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- realm
