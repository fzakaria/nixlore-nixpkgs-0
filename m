From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nirius: 0.9.0 -> 0.10.0
Date: Sat, 14 Nov 2026 22:41:18 +0000
Message-ID: <588168.c6885339581@nixpkgs.nixlore.dev>
In-Reply-To: <588168@nixpkgs.nixlore.dev>
References: <588168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588168#issuecomment-6885339581
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588168`
Commit: [`10eca21a7763ab80e2789ef93be3adc02086abaf`](https://github.com/NixOS/nixpkgs/commit/10eca21a7763ab80e2789ef93be3adc02086abaf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/10eca21a7763ab80e2789ef93be3adc02086abaf..pull/588168/head))
Merge: [`dc8a3f07b781d60ab099f03e516f9e8c35ae5de0`](https://github.com/NixOS/nixpkgs/commit/dc8a3f07b781d60ab099f03e516f9e8c35ae5de0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43649141618/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dbxcdhba0iqdjjjwj1ria3va34xh0vdk-nirius-0.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vizypg48fiqxyzamq2pcww2w9sic7f5b-nirius-0.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nirius

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nirius
