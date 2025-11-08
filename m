From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regex-tui: init at 0.2.0
Date: Sat, 08 Nov 2025 07:35:04 +0000
Message-ID: <459688.c3506106036@nixpkgs.nixlore.dev>
In-Reply-To: <459688@nixpkgs.nixlore.dev>
References: <459688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459688#issuecomment-3506106036
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 459688`
Commit: [`3028f38efb536d6ed0cba051db966893806e8d4f`](https://github.com/NixOS/nixpkgs/commit/3028f38efb536d6ed0cba051db966893806e8d4f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3028f38efb536d6ed0cba051db966893806e8d4f..pull/459688/head))
Merge: [`44d2565e144ade2f8bdcb659a8dc43eeade09c1e`](https://github.com/NixOS/nixpkgs/commit/44d2565e144ade2f8bdcb659a8dc43eeade09c1e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/19189862263

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-459688-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rx6rj621a6qaa2jl7izkqw2w977y61jx-regex-tui-0.2.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-459688-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qirq8icv4h01z6hfr16q5f1l03kxy8r4-regex-tui-0.2.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-459688-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ryvl5fgy714ij2aacmpkzq407bnjbxcn-regex-tui-0.2.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-459688-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2896ah7hh5l9r6365wy0np68sgqqdrj7-regex-tui-0.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- regex-tui

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- regex-tui

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- regex-tui

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- regex-tui
