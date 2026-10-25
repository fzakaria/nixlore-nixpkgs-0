From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunxi-tools: 0-unstable-2025-03-29 -> 0-unstable-2026-11-05
Date: Sun, 25 Oct 2026 05:05:05 +0000
Message-ID: <523710.c6393730676@nixpkgs.nixlore.dev>
In-Reply-To: <523710@nixpkgs.nixlore.dev>
References: <523710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523710#issuecomment-6393730676
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 523710`
Commit: [`30343744c34542b2c024113f4dbf4cdc86e96ebb`](https://github.com/NixOS/nixpkgs/commit/30343744c34542b2c024113f4dbf4cdc86e96ebb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/30343744c34542b2c024113f4dbf4cdc86e96ebb..pull/523710/head))
Merge: [`7bfafa9cc38113599a468ba5d6f229500577a7c8`](https://github.com/NixOS/nixpkgs/commit/7bfafa9cc38113599a468ba5d6f229500577a7c8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40164085491/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m3l9lbm6bsx2n8c536859c0fmvkps526-sunxi-tools-0-unstable-2026-10-11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ml4q5pyx8h902lycnm5db0aa4qi3ydzl-sunxi-tools-0-unstable-2026-10-11
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sunxi-tools

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sunxi-tools
