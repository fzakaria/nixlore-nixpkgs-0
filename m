From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squirrel-sql: 5.1.0 -> 5.2.0
Date: Wed, 11 Nov 2026 11:19:03 +0000
Message-ID: <585431.c6794415343@nixpkgs.nixlore.dev>
In-Reply-To: <585431@nixpkgs.nixlore.dev>
References: <585431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585431#issuecomment-6794415343
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585431`
Commit: [`e26e954d6e6d284815bef58b0b12198d4de01b40`](https://github.com/NixOS/nixpkgs/commit/e26e954d6e6d284815bef58b0b12198d4de01b40) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e26e954d6e6d284815bef58b0b12198d4de01b40..pull/585431/head))
Merge: [`6ca7965b5585d2c565385ff7715ebf71f24a984d`](https://github.com/NixOS/nixpkgs/commit/6ca7965b5585d2c565385ff7715ebf71f24a984d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43010208422/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bm3gc4srfcach1xvfhmjqfimj2np7lxi-squirrel-sql-5.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0g023rkh8dm1vmdkwk6jw22ncaig8l7p-squirrel-sql-5.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- squirrel-sql

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- squirrel-sql
