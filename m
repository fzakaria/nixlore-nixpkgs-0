From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.sidebar: 0.7.0-unstable-2018-11-30 -> 0.7.0
Date: Fri, 30 Oct 2026 14:19:45 +0000
Message-ID: <576237.c6525046298@nixpkgs.nixlore.dev>
In-Reply-To: <576237@nixpkgs.nixlore.dev>
References: <576237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576237#issuecomment-6525046298
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 576237`
Commit: [`76da62d74b8c175d4e6f60e06014f1e97e31b10e`](https://github.com/NixOS/nixpkgs/commit/76da62d74b8c175d4e6f60e06014f1e97e31b10e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/76da62d74b8c175d4e6f60e06014f1e97e31b10e..pull/576237/head))
Merge: [`cf91a66c82a741b2ac7c081eb608111e62652330`](https://github.com/NixOS/nixpkgs/commit/cf91a66c82a741b2ac7c081eb608111e62652330)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41070302302/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/li81fdxzs2inl5dsnl0693yll28mdbsm-tmuxplugin-sidebar-0.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fvi8b7qihyibkbqggg64yg8k09p21i1y-tmuxplugin-sidebar-0.7.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rlpp2c92fagnsnw905waz6qrcf6j5im6-tmuxplugin-sidebar-0.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tmuxPlugins.sidebar

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tmuxPlugins.sidebar

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tmuxPlugins.sidebar
