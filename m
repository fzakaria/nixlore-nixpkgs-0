From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bilibili: 1.19.0-3 -> 1.20.0-2
Date: Sat, 07 Nov 2026 07:11:41 +0000
Message-ID: <583952.c6703768896@nixpkgs.nixlore.dev>
In-Reply-To: <583952@nixpkgs.nixlore.dev>
References: <583952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583952#issuecomment-6703768896
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 583952`
Commit: [`37f4f8ca2477ce317c7ba2f602dd33428b0ccbf9`](https://github.com/NixOS/nixpkgs/commit/37f4f8ca2477ce317c7ba2f602dd33428b0ccbf9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/37f4f8ca2477ce317c7ba2f602dd33428b0ccbf9..pull/583952/head))
Merge: [`3c8c94dcce888f4fc7d246c77ecfda11e79fee2c`](https://github.com/NixOS/nixpkgs/commit/3c8c94dcce888f4fc7d246c77ecfda11e79fee2c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42350076071/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s0a4bggxi1r0391xp5ssil83q8jv3nn8-bilibili-1.20.0-2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bhyxssnz9dnb41mq5d71rqn4s9qw3qls-bilibili-1.20.0-2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bilibili

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bilibili
