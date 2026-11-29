From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-rime: 5.1.16 -> 5.1.17
Date: Sun, 29 Nov 2026 00:17:26 +0000
Message-ID: <594571.c7248009151@nixpkgs.nixlore.dev>
In-Reply-To: <594571@nixpkgs.nixlore.dev>
References: <594571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594571#issuecomment-7248009151
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594571`
Commit: [`bc4a7e10a80fa0a5286845f672d4948d33208535`](https://github.com/NixOS/nixpkgs/commit/bc4a7e10a80fa0a5286845f672d4948d33208535) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bc4a7e10a80fa0a5286845f672d4948d33208535..pull/594571/head))
Merge: [`68b44033b843b8a70bb545b6c8e3e17c59608512`](https://github.com/NixOS/nixpkgs/commit/68b44033b843b8a70bb545b6c8e3e17c59608512)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46205449252/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zfrdhw430njgvh7vwfk83wa1zaxkr5mb-fcitx5-rime-5.1.17
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/limfp9nl6jgh8w0fan9l3f0hr00jzjn9-fcitx5-rime-5.1.17
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fcitx5-rime

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fcitx5-rime
