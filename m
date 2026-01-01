From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-ascii-render: init at 0-unstable-2025-11-18
Date: Thu, 01 Jan 2026 18:58:32 +0000
Message-ID: <463627.c3704001061@nixpkgs.nixlore.dev>
In-Reply-To: <463627@nixpkgs.nixlore.dev>
References: <463627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463627#issuecomment-3704001061
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 463627`
Commit: [`55c333d65878b539f800a2011cf80aa2694d445e`](https://github.com/NixOS/nixpkgs/commit/55c333d65878b539f800a2011cf80aa2694d445e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/55c333d65878b539f800a2011cf80aa2694d445e..pull/463627/head))
Merge: [`6e073f7a452d411ade2ffcb29f9d7c10493aa165`](https://github.com/NixOS/nixpkgs/commit/6e073f7a452d411ade2ffcb29f9d7c10493aa165)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/20643609746

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463627-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s2d19anvca3b51qbckmhxsfky0cmvmc2-c-ascii-render-0-unstable-2025-11-18
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463627-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vbsavwjd4dv6vzxk24507kz087j5yg6p-c-ascii-render-0-unstable-2025-11-18
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-463627-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k3v372kb3imz4hyb77hzclg2yvq6nis2-c-ascii-render-0-unstable-2025-11-18
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-463627-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/23r7nyxsalnh2jsxajs43mb5zlhiywd4-c-ascii-render-0-unstable-2025-11-18
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- c-ascii-render

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- c-ascii-render

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- c-ascii-render

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- c-ascii-render
