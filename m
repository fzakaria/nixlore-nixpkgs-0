From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gruvbox-plus-icons: 6.6.0 -> 6.7.0
Date: Wed, 11 Nov 2026 11:11:21 +0000
Message-ID: <585780.c6794257899@nixpkgs.nixlore.dev>
In-Reply-To: <585780@nixpkgs.nixlore.dev>
References: <585780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585780#issuecomment-6794257899
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585780`
Commit: [`b273e76f048ea1ab6d26c42988d93efc8f46e3a8`](https://github.com/NixOS/nixpkgs/commit/b273e76f048ea1ab6d26c42988d93efc8f46e3a8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b273e76f048ea1ab6d26c42988d93efc8f46e3a8..pull/585780/head))
Merge: [`c208820feb1d773ae6771ffd02d0f0e627c971ee`](https://github.com/NixOS/nixpkgs/commit/c208820feb1d773ae6771ffd02d0f0e627c971ee)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43008928872/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zjr5pci35k4zjk0cql10p5xc49sf8wxh-gruvbox-plus-icons-6.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a1pdis4b7idqvmn54d4zq003xb62r8dh-gruvbox-plus-icons-6.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gruvbox-plus-icons

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gruvbox-plus-icons
