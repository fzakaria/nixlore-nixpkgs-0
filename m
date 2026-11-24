From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ltex-ls-plus: 18.7.0 -> 19.0.0
Date: Tue, 24 Nov 2026 05:09:48 +0000
Message-ID: <592330.c7122683817@nixpkgs.nixlore.dev>
In-Reply-To: <592330@nixpkgs.nixlore.dev>
References: <592330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592330#issuecomment-7122683817
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592330`
Commit: [`bca44f72013438a35d23f6c793834e39d46aca58`](https://github.com/NixOS/nixpkgs/commit/bca44f72013438a35d23f6c793834e39d46aca58) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bca44f72013438a35d23f6c793834e39d46aca58..pull/592330/head))
Merge: [`ab0a086c940321fbe4e5f84ad65d6f95e6966aa5`](https://github.com/NixOS/nixpkgs/commit/ab0a086c940321fbe4e5f84ad65d6f95e6966aa5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45329861247/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gmbm6gwj0avz8m1l06p8rrwrkd78n5cb-ltex-ls-plus-19.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jj8zgjs2ixz1jdhs09zxdsndd9zlz60n-ltex-ls-plus-19.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s4nm1ai0p8j2ph2alx6bimy808awqcdf-ltex-ls-plus-19.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ltex-ls-plus

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ltex-ls-plus

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ltex-ls-plus
