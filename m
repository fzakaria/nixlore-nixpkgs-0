From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slint-viewer: 1.18.1 -> 1.19.0
Date: Sat, 21 Nov 2026 22:07:21 +0000
Message-ID: <591408.c7069954541@nixpkgs.nixlore.dev>
In-Reply-To: <591408@nixpkgs.nixlore.dev>
References: <591408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591408#issuecomment-7069954541
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591408`
Commit: [`6439d3dbeaa970fa4bd00746b9a7baf2b7a14886`](https://github.com/NixOS/nixpkgs/commit/6439d3dbeaa970fa4bd00746b9a7baf2b7a14886) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6439d3dbeaa970fa4bd00746b9a7baf2b7a14886..pull/591408/head))
Merge: [`e6a3bf1702e2c41414f220468a8e0e683d6c237c`](https://github.com/NixOS/nixpkgs/commit/e6a3bf1702e2c41414f220468a8e0e683d6c237c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44953669220/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rx5z7pxl3r49vlybsa1dragcig6834sc-slint-viewer-1.19.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7jvz74rnvikrhp00lbb6hc5fa2lpbkjs-slint-viewer-1.19.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0v2klzamhxal27y8cd52cmp6pvw1wk3h-slint-viewer-1.19.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- slint-viewer

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- slint-viewer

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- slint-viewer
