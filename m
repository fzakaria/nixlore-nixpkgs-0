From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sogo: 5.12.12 -> 5.12.13
Date: Fri, 06 Nov 2026 01:14:50 +0000
Message-ID: <583450.c6673976608@nixpkgs.nixlore.dev>
In-Reply-To: <583450@nixpkgs.nixlore.dev>
References: <583450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583450#issuecomment-6673976608
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583450`
Commit: [`133fa06598db000dc033922d0588b68e2c383c2b`](https://github.com/NixOS/nixpkgs/commit/133fa06598db000dc033922d0588b68e2c383c2b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/133fa06598db000dc033922d0588b68e2c383c2b..pull/583450/head))
Merge: [`0c476bf034c53cb54239fa06e9491af1b17b302a`](https://github.com/NixOS/nixpkgs/commit/0c476bf034c53cb54239fa06e9491af1b17b302a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42142041040/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/85h0115qwydp25x1vddls8x74kidi29w-sogo-5.12.13
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1pv9fgz8rd9b1wm20kqpn1pcx0ibi7vw-sogo-5.12.13
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sogo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sogo
