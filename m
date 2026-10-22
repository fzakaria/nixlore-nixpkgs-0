From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] di-tui: 1.15.0 -> 1.15.1
Date: Thu, 22 Oct 2026 05:18:13 +0000
Message-ID: <573320.c6333349384@nixpkgs.nixlore.dev>
In-Reply-To: <573320@nixpkgs.nixlore.dev>
References: <573320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573320#issuecomment-6333349384
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573320`
Commit: [`4f5f9df76005a94894b88ca444b7e15d0bc5f115`](https://github.com/NixOS/nixpkgs/commit/4f5f9df76005a94894b88ca444b7e15d0bc5f115) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4f5f9df76005a94894b88ca444b7e15d0bc5f115..pull/573320/head))
Merge: [`a59ec807fc93779dca7ac8eee5478aae50eb8a34`](https://github.com/NixOS/nixpkgs/commit/a59ec807fc93779dca7ac8eee5478aae50eb8a34)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39434009138/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wzl8rgx437zirglijrjzcpjmxs8i8vi2-di-tui-1.15.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c0bmdsgwwxh73lm73wz61i2ic5lk4w02-di-tui-1.15.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7znsacksnkr9c78f5nm8x1p4vk9vkrx4-di-tui-1.15.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- di-tui

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- di-tui

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- di-tui
