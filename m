From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jffi: 1.4.1 -> 1.4.4
Date: Fri, 30 Oct 2026 05:38:22 +0000
Message-ID: <580079.c6515851610@nixpkgs.nixlore.dev>
In-Reply-To: <580079@nixpkgs.nixlore.dev>
References: <580079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580079#issuecomment-6515851610
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580079`
Commit: [`4d68e60f4f6b99f02d88af75da44f14202a78895`](https://github.com/NixOS/nixpkgs/commit/4d68e60f4f6b99f02d88af75da44f14202a78895) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4d68e60f4f6b99f02d88af75da44f14202a78895..pull/580079/head))
Merge: [`5c0dfc1bbbcae8d18f2260779df58f6d32dd424f`](https://github.com/NixOS/nixpkgs/commit/5c0dfc1bbbcae8d18f2260779df58f6d32dd424f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41009323807/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vymgcbvf86gkh2pq9pmhhpdglmhzxwg6-jffi-1.4.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yqv0isnp6bk0jy9f6h5vijf69gba8nnv-jffi-1.4.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jffi

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jffi
