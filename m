From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elephant: 2.22.0 -> 2.22.1
Date: Wed, 11 Nov 2026 11:52:29 +0000
Message-ID: <584360.c6795069588@nixpkgs.nixlore.dev>
In-Reply-To: <584360@nixpkgs.nixlore.dev>
References: <584360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584360#issuecomment-6795069588
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 584360`
Commit: [`d75bc8cd46b8b513a5bec1a6ecd292d0b5e2223e`](https://github.com/NixOS/nixpkgs/commit/d75bc8cd46b8b513a5bec1a6ecd292d0b5e2223e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d75bc8cd46b8b513a5bec1a6ecd292d0b5e2223e..pull/584360/head))
Merge: [`0394a2fca107bc9246d2abd41650b35abe431f54`](https://github.com/NixOS/nixpkgs/commit/0394a2fca107bc9246d2abd41650b35abe431f54)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43014731897/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hbjr4bw274hh398k6lp5ihss1mniffnv-elephant-2.22.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/06qcnc22cx9rh2anxahjcl09gwkvj6j0-elephant-2.22.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- elephant

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- elephant
