From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.selectel_selectel: 9.6.0 -> 9.7.0
Date: Wed, 18 Nov 2026 19:43:30 +0000
Message-ID: <589966.c6989572403@nixpkgs.nixlore.dev>
In-Reply-To: <589966@nixpkgs.nixlore.dev>
References: <589966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589966#issuecomment-6989572403
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589966`
Commit: [`444cbd5f23fd5a94ab56c43007d5116dd89deba3`](https://github.com/NixOS/nixpkgs/commit/444cbd5f23fd5a94ab56c43007d5116dd89deba3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/444cbd5f23fd5a94ab56c43007d5116dd89deba3..pull/589966/head))
Merge: [`4ae66931280de68d139f58351db0ac56bacc1df4`](https://github.com/NixOS/nixpkgs/commit/4ae66931280de68d139f58351db0ac56bacc1df4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44370191835/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/by4lg4p316ls6hn04abllhx85n2j5vg5-terraform-provider-selectel-9.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5c2sanwp71l4zzjhv63j3csyp338350x-terraform-provider-selectel-9.7.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j3j0bzc0i58z1fgsr6dk0px5axapq3ak-terraform-provider-selectel-9.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- terraform-providers.selectel_selectel

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- terraform-providers.selectel_selectel

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- terraform-providers.selectel_selectel
