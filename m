From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zennotes-desktop: 2.70.0 -> 2.76.0
Date: Mon, 19 Oct 2026 10:42:59 +0000
Message-ID: <575797.c6265365393@nixpkgs.nixlore.dev>
In-Reply-To: <575797@nixpkgs.nixlore.dev>
References: <575797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575797#issuecomment-6265365393
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575797`
Commit: [`a4d4d3ac30b965d6d1cbe659743d9287600c826d`](https://github.com/NixOS/nixpkgs/commit/a4d4d3ac30b965d6d1cbe659743d9287600c826d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a4d4d3ac30b965d6d1cbe659743d9287600c826d..pull/575797/head))
Merge: [`56f9fa0dc0996ec2f0e3f522eb3ea03d9d34cba2`](https://github.com/NixOS/nixpkgs/commit/56f9fa0dc0996ec2f0e3f522eb3ea03d9d34cba2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39238448992/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kn1biapm9adn5qshqw4fba8nyrr457m5-zennotes-desktop-2.71.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l8n3037cwkl180gxzrq7b3j1c8kcyb0q-zennotes-desktop-2.71.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4pdj0q62l17i1kjxr62znw2gmqhv2hpj-zennotes-desktop-2.71.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zennotes-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zennotes-desktop

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- zennotes-desktop
