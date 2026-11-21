From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smartgit: 26.1.057 -> 26.1.059
Date: Sat, 21 Nov 2026 22:08:19 +0000
Message-ID: <591110.c7069965839@nixpkgs.nixlore.dev>
In-Reply-To: <591110@nixpkgs.nixlore.dev>
References: <591110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591110#issuecomment-7069965839
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591110`
Commit: [`1d8e63a77364a10da9ded312d7e40b531a0bae4a`](https://github.com/NixOS/nixpkgs/commit/1d8e63a77364a10da9ded312d7e40b531a0bae4a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1d8e63a77364a10da9ded312d7e40b531a0bae4a..pull/591110/head))
Merge: [`8296e884d0071676a94010a10da087aecff1b5c1`](https://github.com/NixOS/nixpkgs/commit/8296e884d0071676a94010a10da087aecff1b5c1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44954937256/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mf6b6gvj8rh0qqppxys3gfbxmbjjdlql-smartgit-26.1.059
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i1rm84m4b42xw84s6dyq330nmzw1fdxa-smartgit-26.1.059
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- smartgit

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- smartgit
