From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makemkv: 1.18.4 -> 2.0.0
Date: Wed, 30 Sep 2026 06:55:54 +0000
Message-ID: <568348.c5905862453@nixpkgs.nixlore.dev>
In-Reply-To: <568348@nixpkgs.nixlore.dev>
References: <568348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568348#issuecomment-5905862453
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 568348`
Commit: [`99bf2b0fade95e83574d626458690d8e9b2efb4d`](https://github.com/NixOS/nixpkgs/commit/99bf2b0fade95e83574d626458690d8e9b2efb4d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/99bf2b0fade95e83574d626458690d8e9b2efb4d..pull/568348/head))
Merge: [`2d3317c2ef46d4465e949de5b2bae45bf880e323`](https://github.com/NixOS/nixpkgs/commit/2d3317c2ef46d4465e949de5b2bae45bf880e323)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/36680460710/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g0ps03c5wxvh2mdmzlnvq3lafzvfjf7i-makemkv-2.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- makemkv

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
