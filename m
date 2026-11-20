From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-generic: 1.2.0 -> 1.3.0
Date: Fri, 20 Nov 2026 20:39:39 +0000
Message-ID: <590839.c7050090761@nixpkgs.nixlore.dev>
In-Reply-To: <590839@nixpkgs.nixlore.dev>
References: <590839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590839#issuecomment-7050090761
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590839`
Commit: [`ff475d601ecf69efcfea7b1f766b6ef4421c8470`](https://github.com/NixOS/nixpkgs/commit/ff475d601ecf69efcfea7b1f766b6ef4421c8470) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ff475d601ecf69efcfea7b1f766b6ef4421c8470..pull/590839/head))
Merge: [`1f7007f5270ee2918d993331abf1147ba65d6f7c`](https://github.com/NixOS/nixpkgs/commit/1f7007f5270ee2918d993331abf1147ba65d6f7c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44812466547/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rld35rfymmn13qr8vhb99rczxd115wna-xdg-desktop-portal-generic-1.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hqwrsjgcdgm1dydsz2s8gw4hisyj1li2-xdg-desktop-portal-generic-1.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xdg-desktop-portal-generic

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- xdg-desktop-portal-generic
