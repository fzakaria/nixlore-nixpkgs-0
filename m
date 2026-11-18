From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parca: 0.29.1 -> 0.30.0
Date: Wed, 18 Nov 2026 19:01:37 +0000
Message-ID: <589435.c6988550471@nixpkgs.nixlore.dev>
In-Reply-To: <589435@nixpkgs.nixlore.dev>
References: <589435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589435#issuecomment-6988550471
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589435`
Commit: [`aa9ee7bd08a8f83f11feb1d4ab28a20dbdbfab3f`](https://github.com/NixOS/nixpkgs/commit/aa9ee7bd08a8f83f11feb1d4ab28a20dbdbfab3f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aa9ee7bd08a8f83f11feb1d4ab28a20dbdbfab3f..pull/589435/head))
Merge: [`72c1db0f5f3b93e06b21c736a1f5cc0684ea73a5`](https://github.com/NixOS/nixpkgs/commit/72c1db0f5f3b93e06b21c736a1f5cc0684ea73a5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44372106922/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rqx7b9pqy9wsyrz2aqqizsf8y4fm8nx3-parca-0.30.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q0i6z3wapzipcx2apw0mqp45iyx2lbdb-parca-0.30.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- parca

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- parca
