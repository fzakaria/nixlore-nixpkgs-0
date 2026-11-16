From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] budget-tracker-tui: 1.7.0 -> 1.8.1
Date: Mon, 16 Nov 2026 22:08:28 +0000
Message-ID: <589053.c6930852612@nixpkgs.nixlore.dev>
In-Reply-To: <589053@nixpkgs.nixlore.dev>
References: <589053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589053#issuecomment-6930852612
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589053`
Commit: [`8dbac947fa5b76022a3a6725b57bb6469073590d`](https://github.com/NixOS/nixpkgs/commit/8dbac947fa5b76022a3a6725b57bb6469073590d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8dbac947fa5b76022a3a6725b57bb6469073590d..pull/589053/head))
Merge: [`077cd0fb5cd7e2eaddfe75aeaea03e24dc86affd`](https://github.com/NixOS/nixpkgs/commit/077cd0fb5cd7e2eaddfe75aeaea03e24dc86affd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43964937916/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g8jxg9jqm414agy8w7qvh5sij85g0j6h-budget-tracker-tui-1.8.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/swbnh94y79hms2asnb30pq4y18bk82ff-budget-tracker-tui-1.8.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gd9ckv534dy028c2rc3vz5q626cfns5y-budget-tracker-tui-1.8.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- budget-tracker-tui

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- budget-tracker-tui

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- budget-tracker-tui
