From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangojuice: 0.8.9 -> 0.9.0
Date: Thu, 14 May 2026 19:06:51 +0000
Message-ID: <520172.c4453877416@nixpkgs.nixlore.dev>
In-Reply-To: <520172@nixpkgs.nixlore.dev>
References: <520172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520172#issuecomment-4453877416
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520172`
Commit: [`9bb0ab2af46c0b5cc020e2d1627666f27b364d44`](https://github.com/NixOS/nixpkgs/commit/9bb0ab2af46c0b5cc020e2d1627666f27b364d44) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9bb0ab2af46c0b5cc020e2d1627666f27b364d44..pull/520172/head))
Merge: [`daebbf935d35bdfb30d37e9a4c82ee02351bd93e`](https://github.com/NixOS/nixpkgs/commit/daebbf935d35bdfb30d37e9a4c82ee02351bd93e)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25879561110

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520172-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/y3aaym55aml0ybrzkap5lv0gb3m51g1x-mangojuice-0.9.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520172-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/nf11b5f2c9wfgdk8kv0sdan8phvzn33k-mangojuice-0.9.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mangojuice

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mangojuice

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
