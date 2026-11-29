From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snippetpixie: 1.5.3 -> 1.5.4
Date: Sun, 29 Nov 2026 23:35:37 +0000
Message-ID: <595284.c7264577549@nixpkgs.nixlore.dev>
In-Reply-To: <595284@nixpkgs.nixlore.dev>
References: <595284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595284#issuecomment-7264577549
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595284`
Commit: [`7abc0d50e39cfffe4d747162bc877b8c44f3e623`](https://github.com/NixOS/nixpkgs/commit/7abc0d50e39cfffe4d747162bc877b8c44f3e623) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7abc0d50e39cfffe4d747162bc877b8c44f3e623..pull/595284/head))
Merge: [`bddfd7dc2d98c4f207833ed0a1cc4a79ab001371`](https://github.com/NixOS/nixpkgs/commit/bddfd7dc2d98c4f207833ed0a1cc4a79ab001371)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46323940841/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/64dp0m0ncchn7svz55vzmpb9nb72vj89-snippetpixie-1.5.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0p43cx18c7a2jypbm8j05wzz28jh8mm8-snippetpixie-1.5.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- snippetpixie

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- snippetpixie
