From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.smarthq: 1.3.0 -> 1.4.0
Date: Wed, 11 Nov 2026 10:59:34 +0000
Message-ID: <585925.c6794015888@nixpkgs.nixlore.dev>
In-Reply-To: <585925@nixpkgs.nixlore.dev>
References: <585925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585925#issuecomment-6794015888
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585925`
Commit: [`01a6dc3b46dfeef01a8af457936345aabf8bbaf9`](https://github.com/NixOS/nixpkgs/commit/01a6dc3b46dfeef01a8af457936345aabf8bbaf9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/01a6dc3b46dfeef01a8af457936345aabf8bbaf9..pull/585925/head))
Merge: [`2d037753a7d0e39ad3e350f36537e5a9bbd791ee`](https://github.com/NixOS/nixpkgs/commit/2d037753a7d0e39ad3e350f36537e5a9bbd791ee)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43007917472/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sqvsqbac5ny09gaxn4iy06m2az5fqpmb-python3.14-geappliances-smarthq-1.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l4g213kdc91mxc9cfksmkxlb3s58pqlh-python3.14-geappliances-smarthq-1.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-components.smarthq

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-components.smarthq
