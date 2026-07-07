From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] killport: 2.0.0 -> 2.0.1
Date: Tue, 07 Jul 2026 05:29:43 +0000
Message-ID: <539064.c4900483516@nixpkgs.nixlore.dev>
In-Reply-To: <539064@nixpkgs.nixlore.dev>
References: <539064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539064#issuecomment-4900483516
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 539064`
Commit: [`8da5ada842930b430615c1598ba20ef1e7ef63d9`](https://github.com/NixOS/nixpkgs/commit/8da5ada842930b430615c1598ba20ef1e7ef63d9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8da5ada842930b430615c1598ba20ef1e7ef63d9..pull/539064/head))
Merge: [`a6f8f1c55fa8897eadf96e8e621e9cf159ddeefe`](https://github.com/NixOS/nixpkgs/commit/a6f8f1c55fa8897eadf96e8e621e9cf159ddeefe)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/28843647590/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/gz1dqmvmfw7xd2xcz884l68465i6y0rz-killport-2.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/4kfb5slzr6q42xfk114i6d34qvqmsxa1-killport-2.0.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/lz5mwmw910a7i7b0jv95gn466n573zqa-killport-2.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- killport

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- killport

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- killport
