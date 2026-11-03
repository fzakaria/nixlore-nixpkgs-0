From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adriconf: 2.7.3 -> 2.7.5
Date: Tue, 03 Nov 2026 05:09:06 +0000
Message-ID: <581809.c6595974336@nixpkgs.nixlore.dev>
In-Reply-To: <581809@nixpkgs.nixlore.dev>
References: <581809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581809#issuecomment-6595974336
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581809`
Commit: [`3d132285435c05b735ccd2020a913de0cf37e235`](https://github.com/NixOS/nixpkgs/commit/3d132285435c05b735ccd2020a913de0cf37e235) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3d132285435c05b735ccd2020a913de0cf37e235..pull/581809/head))
Merge: [`92bba24e212da5e1dc9e4e27404ec5450043d5b3`](https://github.com/NixOS/nixpkgs/commit/92bba24e212da5e1dc9e4e27404ec5450043d5b3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41581940415/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d85ywpian630vhk6zvhi254vq3xxr2zs-adriconf-2.7.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yi661d6iwmy8r64k1cd6716q98lywcli-adriconf-2.7.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- adriconf

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- adriconf
