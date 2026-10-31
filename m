From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-sdk-for-cpp.storage-queues: 12.6.0 -> 12.7.0
Date: Sat, 31 Oct 2026 04:31:04 +0000
Message-ID: <520320.c6539028900@nixpkgs.nixlore.dev>
In-Reply-To: <520320@nixpkgs.nixlore.dev>
References: <520320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520320#issuecomment-6539028900
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 520320 --eval local`
Commit: [`85789ec366b557bdd0ffab0e28c1f48883723de7`](https://github.com/NixOS/nixpkgs/commit/85789ec366b557bdd0ffab0e28c1f48883723de7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/85789ec366b557bdd0ffab0e28c1f48883723de7..pull/520320/head))
Merge: [`c435bd159e4b32867a884cf1d7ee19c69cac9313`](https://github.com/NixOS/nixpkgs/commit/c435bd159e4b32867a884cf1d7ee19c69cac9313)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41166637961/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6417a2q8b1w12apy5my1lacmks87yq0l-azure-sdk-for-cpp-storage-queues-12.7.0-dev \
  /nix/store/1vaq2g7vhwrbigqxi9q29jyxb1jxg94y-azure-sdk-for-cpp-storage-queues-12.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mnmzbwj40cn6z8x4k5yvwzmnp0yax03z-azure-sdk-for-cpp-storage-queues-12.7.0 \
  /nix/store/9pidcq4yd63id300w2hk2qpkh46kar3m-azure-sdk-for-cpp-storage-queues-12.7.0-dev
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ylhlwysd1pz1mbjlq7x640nx8j51mgfz-azure-sdk-for-cpp-storage-queues-12.7.0 \
  /nix/store/rx69y9krbp6amqc7cqs9rn762fr5vylh-azure-sdk-for-cpp-storage-queues-12.7.0-dev
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- azure-sdk-for-cpp.storage-queues

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- azure-sdk-for-cpp.storage-queues

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- azure-sdk-for-cpp.storage-queues
