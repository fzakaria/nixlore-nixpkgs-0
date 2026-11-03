From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actiona: 3.11.4 -> 3.11.5
Date: Tue, 03 Nov 2026 04:34:25 +0000
Message-ID: <582435.c6595540505@nixpkgs.nixlore.dev>
In-Reply-To: <582435@nixpkgs.nixlore.dev>
References: <582435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582435#issuecomment-6595540505
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582435`
Commit: [`82fbabd5ec1f1d04b49af2d03c346b51f361389e`](https://github.com/NixOS/nixpkgs/commit/82fbabd5ec1f1d04b49af2d03c346b51f361389e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/82fbabd5ec1f1d04b49af2d03c346b51f361389e..pull/582435/head))
Merge: [`65a8ea971f7cb72bab1c4ee86846bfa330dfe5c8`](https://github.com/NixOS/nixpkgs/commit/65a8ea971f7cb72bab1c4ee86846bfa330dfe5c8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41575591215/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6pq5d8m04q9xm3sag8m2dlyyqn00qzkn-actiona-3.11.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ydk8ncgx9813ma4v308hxqmj541jl4fk-actiona-3.11.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- actiona

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- actiona
