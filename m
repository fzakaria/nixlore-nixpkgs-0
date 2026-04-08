From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tink-tinkey: init at 1.14.1
Date: Wed, 08 Apr 2026 06:11:19 +0000
Message-ID: <502320.c4204198531@nixpkgs.nixlore.dev>
In-Reply-To: <502320@nixpkgs.nixlore.dev>
References: <502320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502320#issuecomment-4204198531
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502320`
Commit: [`d0617a52c33d73e71aefbd08fed5a7aecdc88d32`](https://github.com/NixOS/nixpkgs/commit/d0617a52c33d73e71aefbd08fed5a7aecdc88d32) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d0617a52c33d73e71aefbd08fed5a7aecdc88d32..pull/502320/head))
Merge: [`83cfbbccd35ff2289af83f49e9225505c2d842db`](https://github.com/NixOS/nixpkgs/commit/83cfbbccd35ff2289af83f49e9225505c2d842db)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/24120673426

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502320-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xnv8fa7b08imrd5v5crakxmlbiq4q66d-tink-tinkey-1.13.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502320-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8d53730xm4m8p5b8zjbmxzr92w6gz4g3-tink-tinkey-1.13.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tink-tinkey

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tink-tinkey
