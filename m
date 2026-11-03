From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vnstat: 2.13 -> 2.14
Date: Tue, 03 Nov 2026 05:19:45 +0000
Message-ID: <581528.c6596112991@nixpkgs.nixlore.dev>
In-Reply-To: <581528@nixpkgs.nixlore.dev>
References: <581528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581528#issuecomment-6596112991
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581528`
Commit: [`42254322548a00c6dec3088cf7d25d69be6c03f9`](https://github.com/NixOS/nixpkgs/commit/42254322548a00c6dec3088cf7d25d69be6c03f9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/42254322548a00c6dec3088cf7d25d69be6c03f9..pull/581528/head))
Merge: [`b02bd8ef35c2aa490d11353d91bdb38a01d890d2`](https://github.com/NixOS/nixpkgs/commit/b02bd8ef35c2aa490d11353d91bdb38a01d890d2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41582997000/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a2jz6fp15ahqy6ssic587hrmdwn0iqmd-vnstat-2.14
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/saq4hx4q731j67cgyd6zm7xgpc13nr7x-vnstat-2.14
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vnstat

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vnstat
