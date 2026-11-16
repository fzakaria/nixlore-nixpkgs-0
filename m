From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] throne: 1.4.1 -> 1.4.2
Date: Mon, 16 Nov 2026 22:20:14 +0000
Message-ID: <588550.c6931115081@nixpkgs.nixlore.dev>
In-Reply-To: <588550@nixpkgs.nixlore.dev>
References: <588550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588550#issuecomment-6931115081
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588550`
Commit: [`ccae7123789f0241b0c8b520e74984693d8bf0aa`](https://github.com/NixOS/nixpkgs/commit/ccae7123789f0241b0c8b520e74984693d8bf0aa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ccae7123789f0241b0c8b520e74984693d8bf0aa..pull/588550/head))
Merge: [`71bf84e4b156359e120a2b41cfe1984f0420719a`](https://github.com/NixOS/nixpkgs/commit/71bf84e4b156359e120a2b41cfe1984f0420719a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43966130338/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8mmw2kkz07x9l8yrwr6fz15hbs8sb2db-throne-1.4.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nbnj076rgcjq96aiciifsm6kbzqnqpni-throne-1.4.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- throne

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- throne
