From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drumkv1: 1.4.3 -> 1.5.2
Date: Thu, 22 Oct 2026 03:38:32 +0000
Message-ID: <566263.c6332082200@nixpkgs.nixlore.dev>
In-Reply-To: <566263@nixpkgs.nixlore.dev>
References: <566263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566263#issuecomment-6332082200
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 566263`
Commit: [`f5252443f04ce6f6557969c0075941e7a74a6d5e`](https://github.com/NixOS/nixpkgs/commit/f5252443f04ce6f6557969c0075941e7a74a6d5e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f5252443f04ce6f6557969c0075941e7a74a6d5e..pull/566263/head))
Merge: [`93769b0efa5795273e495c8abe6be94130740321`](https://github.com/NixOS/nixpkgs/commit/93769b0efa5795273e495c8abe6be94130740321)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39717576733/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2f7wpdnj44ld714s85a5kby02yjgvh7i-drumkv1-1.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ah4sj8ca0h5ahb6yhqzv2r152xwwmi60-drumkv1-1.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- drumkv1

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- drumkv1

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
