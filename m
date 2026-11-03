From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf-zsh-plugin: 1.0.0-unstable-2026-09-07 -> 1.0.0-unstable-2026-11-02
Date: Tue, 03 Nov 2026 04:08:32 +0000
Message-ID: <582487.c6595206696@nixpkgs.nixlore.dev>
In-Reply-To: <582487@nixpkgs.nixlore.dev>
References: <582487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582487#issuecomment-6595206696
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582487`
Commit: [`55177b9347396821ff6d84130b30dc2fd126845a`](https://github.com/NixOS/nixpkgs/commit/55177b9347396821ff6d84130b30dc2fd126845a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/55177b9347396821ff6d84130b30dc2fd126845a..pull/582487/head))
Merge: [`14a563078dba74c06862a3c2573c4e6aa499f0c0`](https://github.com/NixOS/nixpkgs/commit/14a563078dba74c06862a3c2573c4e6aa499f0c0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41575651993/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0zkyl0k168r5s23jg7ab0jrfahnsksbm-fzf-zsh-plugin-1.0.0-unstable-2026-11-02
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/86s54flvbb2jlryjlxxyf1g32xazm6m5-fzf-zsh-plugin-1.0.0-unstable-2026-11-02
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4s0giln2fs3b62dpwcvplq8rip9ryd3z-fzf-zsh-plugin-1.0.0-unstable-2026-11-02
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fzf-zsh-plugin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fzf-zsh-plugin

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- fzf-zsh-plugin
