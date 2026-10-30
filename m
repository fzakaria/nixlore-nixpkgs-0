From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comrade: 0.2.2 -> 0.3.1
Date: Fri, 30 Oct 2026 05:15:55 +0000
Message-ID: <580654.c6515569836@nixpkgs.nixlore.dev>
In-Reply-To: <580654@nixpkgs.nixlore.dev>
References: <580654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580654#issuecomment-6515569836
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580654`
Commit: [`103fc60e5f14277e32db3776c4efc49c9772e9c0`](https://github.com/NixOS/nixpkgs/commit/103fc60e5f14277e32db3776c4efc49c9772e9c0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/103fc60e5f14277e32db3776c4efc49c9772e9c0..pull/580654/head))
Merge: [`dc7e21ea308132a5d65fc69b37b0f6084e859592`](https://github.com/NixOS/nixpkgs/commit/dc7e21ea308132a5d65fc69b37b0f6084e859592)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41007286412/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dp392111kam3lna7r7ldr6zzimdj6bkg-comrade-0.3.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l6gf1hc6lb9b3ig761nbn2zky6k3515f-comrade-0.3.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- comrade

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- comrade
