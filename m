From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] algol68g: 3.12.1->3.12.2
Date: Wed, 03 Jun 2026 20:08:20 +0000
Message-ID: <527712.c4616289882@nixpkgs.nixlore.dev>
In-Reply-To: <527712@nixpkgs.nixlore.dev>
References: <527712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527712#issuecomment-4616289882
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 527712`
Commit: [`da6e3de5506f5d9d359c6fa02a14535589f74c3f`](https://github.com/NixOS/nixpkgs/commit/da6e3de5506f5d9d359c6fa02a14535589f74c3f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/da6e3de5506f5d9d359c6fa02a14535589f74c3f..pull/527712/head))
Merge: [`96407eb039f7c8c8007b1ab9e9e42912217d8126`](https://github.com/NixOS/nixpkgs/commit/96407eb039f7c8c8007b1ab9e9e42912217d8126)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26909543926

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-527712-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/ajvfz7r8qyq7ycbvfrvznnraajd452bn-algol68g-3.12.2 \
  /nix/store/y3h3114606skcc8ycjzgqyhb6w83lx15-algol68g-3.12.2-doc \
  /nix/store/k8jdsl1fqcmp0ylpypi5zqx250q461k1-algol68g-3.12.2-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-527712-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/0v247rx4mrxrjhlmdqaf77l07m8ilqq0-algol68g-3.12.2 \
  /nix/store/rb42mfzshc7zmbwcdxqslh4dg45zm8ha-algol68g-3.12.2-doc \
  /nix/store/6skm51cjn0d3y07d61d11p8210g4labl-algol68g-3.12.2-man
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-527712-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/42zckw3dwsyx8hlaq2xzjqnpjpdp82lg-algol68g-3.12.2 \
  /nix/store/kl5cllvra3rj67536rxffic7kwk2nx7m-algol68g-3.12.2-doc \
  /nix/store/2r42a5cha836xh3krgnj8wnrgbhszmk2-algol68g-3.12.2-man
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-527712-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/vd68wwlakncj9spzvcf9v79hmdxsa9xs-algol68g-3.12.2 \
  /nix/store/mwrxb614nm387dw3cxplnmqk7zpmb1x1-algol68g-3.12.2-doc \
  /nix/store/ymc1360vppbnsbpl7q4700dlvz2dr1ix-algol68g-3.12.2-man
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- algol68g

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- algol68g

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- algol68g

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- algol68g
