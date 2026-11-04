From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_h2o:_2.3.0-rolling-2026-10-27_=E2=86=92_2.3.0-r?= =?utf-8?q?olling-2026-11-05?=
Date: Wed, 04 Nov 2026 14:46:23 +0000
Message-ID: <580353.c6633654312@nixpkgs.nixlore.dev>
In-Reply-To: <580353@nixpkgs.nixlore.dev>
References: <580353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580353#issuecomment-6633654312
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 580353`
Commit: [`3e26acd32cc052e14ed43ad94f5e802cff70964c`](https://github.com/NixOS/nixpkgs/commit/3e26acd32cc052e14ed43ad94f5e802cff70964c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3e26acd32cc052e14ed43ad94f5e802cff70964c..pull/580353/head))
Merge: [`d46fcf3f5d6fa2f931c0062cb5a1bfb103f5666a`](https://github.com/NixOS/nixpkgs/commit/d46fcf3f5d6fa2f931c0062cb5a1bfb103f5666a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41850039054/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rx08s1pkym4s4fczd9fxkl3mrj3ar15n-h2o-2.3.0-rolling-2026-11-04-man \
  /nix/store/60gir54b8mcc7n46z9sd2mbs916grd9w-h2o-2.3.0-rolling-2026-11-04 \
  /nix/store/lpma643pnr1mq53h8d324h9ck4p3p7l3-h2o-2.3.0-rolling-2026-11-04-lib \
  /nix/store/4fmdcj2l642y6w1rh034wzr0dlgxy8ln-h2o-2.3.0-rolling-2026-11-04-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sm4k0gki8sam82nm3ynb7z6m7fyy4dgh-h2o-2.3.0-rolling-2026-11-04-dev \
  /nix/store/aaqwhjxhr9lnnkpzbpap40apa8g3i1kf-h2o-2.3.0-rolling-2026-11-04 \
  /nix/store/pkkfqyb10fad9s0pmqkzlpq4s4pnf9id-h2o-2.3.0-rolling-2026-11-04-man \
  /nix/store/mazr8vy16c45cwgvdcqy1afdw4p09x9h-h2o-2.3.0-rolling-2026-11-04-lib
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- h2o

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- h2o
