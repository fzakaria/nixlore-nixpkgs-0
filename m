From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roxterm: 3.18.2 -> 3.18.3
Date: Wed, 11 Nov 2026 11:26:19 +0000
Message-ID: <585055.c6794557328@nixpkgs.nixlore.dev>
In-Reply-To: <585055@nixpkgs.nixlore.dev>
References: <585055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585055#issuecomment-6794557328
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585055`
Commit: [`ed26e76cd58f047c281f20a52ec956d2009f816b`](https://github.com/NixOS/nixpkgs/commit/ed26e76cd58f047c281f20a52ec956d2009f816b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ed26e76cd58f047c281f20a52ec956d2009f816b..pull/585055/head))
Merge: [`cf9a146e55d0c646746bf78132d0a252e3f55b9f`](https://github.com/NixOS/nixpkgs/commit/cf9a146e55d0c646746bf78132d0a252e3f55b9f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43011627023/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/paarlrdjzfrzsjpfdd36wqgcqwwxjmdj-roxterm-3.18.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d8nvdcjichgcbi575crympyml0sv9hi4-roxterm-3.18.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- roxterm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- roxterm
