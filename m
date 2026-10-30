From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-vertical-canvas: 1.6.6 -> 1.6.7
Date: Fri, 30 Oct 2026 05:24:26 +0000
Message-ID: <580393.c6515678176@nixpkgs.nixlore.dev>
In-Reply-To: <580393@nixpkgs.nixlore.dev>
References: <580393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580393#issuecomment-6515678176
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580393`
Commit: [`9036d6bda41e05787c85af032b77a2980695a090`](https://github.com/NixOS/nixpkgs/commit/9036d6bda41e05787c85af032b77a2980695a090) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9036d6bda41e05787c85af032b77a2980695a090..pull/580393/head))
Merge: [`3e066ffffaef68a0ea63a48023b79f504d2553d0`](https://github.com/NixOS/nixpkgs/commit/3e066ffffaef68a0ea63a48023b79f504d2553d0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41008017453/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bik850j9ahp8k8mc2lmsbsa65gznn3rz-obs-vertical-canvas-1.6.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2zpmp34cj7r3pg3m62mbh16c9y3pfw3m-obs-vertical-canvas-1.6.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- obs-studio-plugins.obs-vertical-canvas

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- obs-studio-plugins.obs-vertical-canvas
