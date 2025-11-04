From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvfn: init at 5.1.0
Date: Tue, 04 Nov 2025 22:19:07 +0000
Message-ID: <433639.c3488205910@nixpkgs.nixlore.dev>
In-Reply-To: <433639@nixpkgs.nixlore.dev>
References: <433639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433639#issuecomment-3488205910
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 433639`
Commit: [`4005a5915e0f1a8020f8c13960abbc3ba5586ec6`](https://github.com/NixOS/nixpkgs/commit/4005a5915e0f1a8020f8c13960abbc3ba5586ec6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4005a5915e0f1a8020f8c13960abbc3ba5586ec6..pull/433639/head))
Merge: [`333e596f97cce0ff05dbcdfba0e85e7ee1d7ae01`](https://github.com/NixOS/nixpkgs/commit/333e596f97cce0ff05dbcdfba0e85e7ee1d7ae01)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/19084381918

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-433639-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fgqv3igr9y54x37d1370qgn501wwclr5-libvfn-5.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-433639-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g5z17yffc4h5zyn93sf1xdkhx6pphm81-libvfn-5.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- libvfn

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- libvfn
