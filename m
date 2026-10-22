From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscadPackages.bosl2: 2.0.755 -> 2.0.779
Date: Thu, 22 Oct 2026 00:29:23 +0000
Message-ID: <567007.c6329683791@nixpkgs.nixlore.dev>
In-Reply-To: <567007@nixpkgs.nixlore.dev>
References: <567007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567007#issuecomment-6329683791
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 567007`
Commit: [`ccefcb0260dfc6d5a5e073fac5bf572f606a19f8`](https://github.com/NixOS/nixpkgs/commit/ccefcb0260dfc6d5a5e073fac5bf572f606a19f8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ccefcb0260dfc6d5a5e073fac5bf572f606a19f8..pull/567007/head))
Merge: [`e43ab996d940999ad4cf43566bdb2d1c0f893862`](https://github.com/NixOS/nixpkgs/commit/e43ab996d940999ad4cf43566bdb2d1c0f893862)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39699616457/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0x98fminwjpbhazd820j9dbrgh7h7s3q-openscad-package-bosl2-2.0.769
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c0n9h1pmlwiyldyap3v6xsdfn8920fac-openscad-package-bosl2-2.0.769
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0y3j6d8417blyq4sw66id83fbmw6avdc-openscad-package-bosl2-2.0.769
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- openscadPackages.bosl2

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- openscadPackages.bosl2

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- openscadPackages.bosl2
