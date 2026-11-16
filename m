From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paretosecurity: 0.3.24 -> 0.3.26
Date: Mon, 16 Nov 2026 21:21:16 +0000
Message-ID: <588936.c6929733896@nixpkgs.nixlore.dev>
In-Reply-To: <588936@nixpkgs.nixlore.dev>
References: <588936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588936#issuecomment-6929733896
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588936`
Commit: [`f175f7d1e8e3e7e4a3fa07dd9d2a8263941dfce4`](https://github.com/NixOS/nixpkgs/commit/f175f7d1e8e3e7e4a3fa07dd9d2a8263941dfce4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f175f7d1e8e3e7e4a3fa07dd9d2a8263941dfce4..pull/588936/head))
Merge: [`e5ac436d49e8d6329e121f03eded2f81fbe355aa`](https://github.com/NixOS/nixpkgs/commit/e5ac436d49e8d6329e121f03eded2f81fbe355aa)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43958639783/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9811nbwlx8bmk163xp3k4x7gzl2sh3vd-paretosecurity-0.3.26
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/52iwcf7ymwmgsl9krfmvggrzx9nvas0f-paretosecurity-0.3.26
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- paretosecurity

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- paretosecurity
