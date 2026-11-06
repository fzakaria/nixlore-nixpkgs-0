From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npm-groovy-lint: 17.0.5 -> 19.0.0
Date: Fri, 06 Nov 2026 04:09:17 +0000
Message-ID: <582631.c6676627111@nixpkgs.nixlore.dev>
In-Reply-To: <582631@nixpkgs.nixlore.dev>
References: <582631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582631#issuecomment-6676627111
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 582631`
Commit: [`3ff0670226a126fac31a63f9b882c0f101867915`](https://github.com/NixOS/nixpkgs/commit/3ff0670226a126fac31a63f9b882c0f101867915) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3ff0670226a126fac31a63f9b882c0f101867915..pull/582631/head))
Merge: [`d1759c6a8c6ae6f72d6c7800d9284a57dbcc8dbe`](https://github.com/NixOS/nixpkgs/commit/d1759c6a8c6ae6f72d6c7800d9284a57dbcc8dbe)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42160354345/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7wvk39525r2xlzlvmz3mk1pypcyswh4m-npm-groovy-lint-19.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/36xmzpb9y73c00pn2wkx693b3814glsm-npm-groovy-lint-19.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/amc4h9adf6ddwlf7rw4mqggd2fzj6ax4-npm-groovy-lint-19.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- npm-groovy-lint

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- npm-groovy-lint

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- npm-groovy-lint
