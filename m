From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankiAddons.anki-connect: 25.11.9.0 -> 26.11.22.0
Date: Fri, 30 Oct 2026 14:14:57 +0000
Message-ID: <577271.c6524943706@nixpkgs.nixlore.dev>
In-Reply-To: <577271@nixpkgs.nixlore.dev>
References: <577271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577271#issuecomment-6524943706
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 577271`
Commit: [`85607826520fa5522d007982dca7bc9c7116952b`](https://github.com/NixOS/nixpkgs/commit/85607826520fa5522d007982dca7bc9c7116952b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/85607826520fa5522d007982dca7bc9c7116952b..pull/577271/head))
Merge: [`92447fc6787b4ce158a1b2d481bd761a748029d6`](https://github.com/NixOS/nixpkgs/commit/92447fc6787b4ce158a1b2d481bd761a748029d6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41069541972/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/34qzrfnm1a37yk1kdjd6fj9zv0jcbnfc-anki-addon-anki-connect-26.10.14.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jhagkd0nhb0g7imi04hfhvm1wk2pq2sn-anki-addon-anki-connect-26.10.14.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5qd8qgiswbpbym0mdqx11i316df7gnzl-anki-addon-anki-connect-26.10.14.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ankiAddons.anki-connect

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ankiAddons.anki-connect

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ankiAddons.anki-connect
