From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postcss: 8.5.28 -> 8.5.33
Date: Wed, 21 Oct 2026 07:31:37 +0000
Message-ID: <570532.c6310593302@nixpkgs.nixlore.dev>
In-Reply-To: <570532@nixpkgs.nixlore.dev>
References: <570532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570532#issuecomment-6310593302
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 570532`
Commit: [`14d4fd60d4966681a881946696a4cce0ddf4b877`](https://github.com/NixOS/nixpkgs/commit/14d4fd60d4966681a881946696a4cce0ddf4b877) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/14d4fd60d4966681a881946696a4cce0ddf4b877..pull/570532/head))
Merge: [`e52d268484a1fc9067d79486d7108a3405b1f3d9`](https://github.com/NixOS/nixpkgs/commit/e52d268484a1fc9067d79486d7108a3405b1f3d9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39561925785/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3s69bcmpash1f0w27nqzl49477xni6g2-postcss-8.5.30
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l5kvv9mjfvcf458gqki35p62hyh67ja7-postcss-8.5.30
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4gc2zrvamb97rrr8yk9qqwsk5g1nc5cs-postcss-8.5.30
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- postcss

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- postcss

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- postcss
