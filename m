From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unqlite: 1.1.9 -> 1.2.1
Date: Tue, 23 Jun 2026 16:40:08 +0000
Message-ID: <534642.c4781395247@nixpkgs.nixlore.dev>
In-Reply-To: <534642@nixpkgs.nixlore.dev>
References: <534642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534642#issuecomment-4781395247
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 534642`
Commit: [`b67e0da9446ac20617fe87f1c4d9024863f9a52a`](https://github.com/NixOS/nixpkgs/commit/b67e0da9446ac20617fe87f1c4d9024863f9a52a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b67e0da9446ac20617fe87f1c4d9024863f9a52a..pull/534642/head))
Merge: [`c1b5fd53fd05a2374ea5eb7759b85515ffb9d34f`](https://github.com/NixOS/nixpkgs/commit/c1b5fd53fd05a2374ea5eb7759b85515ffb9d34f)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/28041139588/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/xqylmq0dqb97jrsb9wb29d2q11f6ddwr-unqlite-1.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/mwfxxx8ywl9vww6zdy4z854ylaww2svz-unqlite-1.2.1
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/3gil4qkis5hcsnsvccxwihsphh3hkqnc-unqlite-1.2.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/9qjf0hkzv67xsmi4l2mwzw4957cp5xkf-unqlite-1.2.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- unqlite

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- unqlite

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- unqlite

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- unqlite
