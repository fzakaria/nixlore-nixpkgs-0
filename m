From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bichon: 2.2.0 -> 2.4.0
Date: Thu, 12 Nov 2026 16:00:23 +0000
Message-ID: <587012.c6828689689@nixpkgs.nixlore.dev>
In-Reply-To: <587012@nixpkgs.nixlore.dev>
References: <587012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587012#issuecomment-6828689689
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587012`
Commit: [`8ae7a6480ea38ab019616fb2fa2766435f0d3539`](https://github.com/NixOS/nixpkgs/commit/8ae7a6480ea38ab019616fb2fa2766435f0d3539) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8ae7a6480ea38ab019616fb2fa2766435f0d3539..pull/587012/head))
Merge: [`ea377d4ce7417301cd688eeefa0c87e436dd14c7`](https://github.com/NixOS/nixpkgs/commit/ea377d4ce7417301cd688eeefa0c87e436dd14c7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43244973754/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/85wrb063vfc5jp67ag4ppypp4blawzas-bichon-2.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2bd3k79r92abs0ycs6vrrq5v2pci7kkm-bichon-2.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bichon

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bichon
