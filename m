From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wheelwizard: 2.6.2 -> 2.6.4
Date: Fri, 30 Oct 2026 05:22:18 +0000
Message-ID: <580449.c6515651048@nixpkgs.nixlore.dev>
In-Reply-To: <580449@nixpkgs.nixlore.dev>
References: <580449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580449#issuecomment-6515651048
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580449`
Commit: [`695475ae912b489371f4330f68708abb71e90e55`](https://github.com/NixOS/nixpkgs/commit/695475ae912b489371f4330f68708abb71e90e55) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/695475ae912b489371f4330f68708abb71e90e55..pull/580449/head))
Merge: [`d4221e3a9335964c078234d5c0d728801e03198e`](https://github.com/NixOS/nixpkgs/commit/d4221e3a9335964c078234d5c0d728801e03198e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41007828599/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xr7dy8dbrpcfvds22j848qj3y035vpq1-wheelwizard-2.6.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/75ihibcl1vvzbcqjq5ngw9mr844s8zrn-wheelwizard-2.6.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wheelwizard

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wheelwizard
