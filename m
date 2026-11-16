From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bookstack: 26.09.2 -> 26.09.3
Date: Mon, 16 Nov 2026 21:02:54 +0000
Message-ID: <589156.c6929248796@nixpkgs.nixlore.dev>
In-Reply-To: <589156@nixpkgs.nixlore.dev>
References: <589156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589156#issuecomment-6929248796
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589156`
Commit: [`180b6dcd3516c11bd395d875c3fae09aad755886`](https://github.com/NixOS/nixpkgs/commit/180b6dcd3516c11bd395d875c3fae09aad755886) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/180b6dcd3516c11bd395d875c3fae09aad755886..pull/589156/head))
Merge: [`d35c4b471b16092795ed01bfd84f899d97c194fa`](https://github.com/NixOS/nixpkgs/commit/d35c4b471b16092795ed01bfd84f899d97c194fa)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43954814368/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r9gvs7z30b15g65qxfjifn6h5cpliyfb-bookstack-26.09.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gz4smlgi0dcawnzz7b4psgr83jmhpcpb-bookstack-26.09.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bookstack

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bookstack
