From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.e-breuninger_netbox: 5.8.0 -> 6.0.0
Date: Fri, 13 Nov 2026 07:09:02 +0000
Message-ID: <587493.c6846603408@nixpkgs.nixlore.dev>
In-Reply-To: <587493@nixpkgs.nixlore.dev>
References: <587493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587493#issuecomment-6846603408
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587493`
Commit: [`dcd21c2728fce972180c4eddc693ac4e22d0e285`](https://github.com/NixOS/nixpkgs/commit/dcd21c2728fce972180c4eddc693ac4e22d0e285) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dcd21c2728fce972180c4eddc693ac4e22d0e285..pull/587493/head))
Merge: [`44e1ac1f80273cfcb7732adcb09128717f70ffb9`](https://github.com/NixOS/nixpkgs/commit/44e1ac1f80273cfcb7732adcb09128717f70ffb9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43382278027/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/513wcaidbzdg2f5wnsyvvrqjbwcxpqna-terraform-provider-netbox-6.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/350zmg8wy8qpwb155sknpd4cn4hrk09l-terraform-provider-netbox-6.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dm2d5qmr7f8lpwf4m357bv5lz50sqzy6-terraform-provider-netbox-6.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- terraform-providers.e-breuninger_netbox

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- terraform-providers.e-breuninger_netbox

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- terraform-providers.e-breuninger_netbox
