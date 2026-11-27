From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpupad: 4.7.0 -> 4.8.1
Date: Fri, 27 Nov 2026 04:12:45 +0000
Message-ID: <593603.c7209613344@nixpkgs.nixlore.dev>
In-Reply-To: <593603@nixpkgs.nixlore.dev>
References: <593603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593603#issuecomment-7209613344
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593603`
Commit: [`b561a001c72c026e5eb19a9a6f77fc549e098d9c`](https://github.com/NixOS/nixpkgs/commit/b561a001c72c026e5eb19a9a6f77fc549e098d9c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b561a001c72c026e5eb19a9a6f77fc549e098d9c..pull/593603/head))
Merge: [`be4826a9e06923b1585d141f2f8dceb107b305ba`](https://github.com/NixOS/nixpkgs/commit/be4826a9e06923b1585d141f2f8dceb107b305ba)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45937754644/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vhbhlq4h4vhrk3h80jap6lp35h4aqqap-gpupad-4.8.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/91mzm40qymr0nnhmq9p93k6wshsxxy82-gpupad-4.8.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gpupad

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gpupad
