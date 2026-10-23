From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-f-sy-h: 1.67 -> 1.67.1
Date: Fri, 23 Oct 2026 04:35:33 +0000
Message-ID: <557856.c6357473865@nixpkgs.nixlore.dev>
In-Reply-To: <557856@nixpkgs.nixlore.dev>
References: <557856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557856#issuecomment-6357473865
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 557856`
Commit: [`0c5c92a5584c46cadf9074dbf3d02de5ec3ba870`](https://github.com/NixOS/nixpkgs/commit/0c5c92a5584c46cadf9074dbf3d02de5ec3ba870) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0c5c92a5584c46cadf9074dbf3d02de5ec3ba870..pull/557856/head))
Merge: [`66a7f2fee819a1ff016cacff5dd6a482120461ca`](https://github.com/NixOS/nixpkgs/commit/66a7f2fee819a1ff016cacff5dd6a482120461ca)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39900777729/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ndkhv3d2hfhij4wv4jb1y3fpcy5h9fq8-zsh-f-sy-h-1.67.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5c4d5z35wmm59286fsjbc0yc88ha71fw-zsh-f-sy-h-1.67.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p8cq5ms6hxc7g6j6c8vsxqik0mpi4i3x-zsh-f-sy-h-1.67.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zsh-f-sy-h

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zsh-f-sy-h

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- zsh-f-sy-h
