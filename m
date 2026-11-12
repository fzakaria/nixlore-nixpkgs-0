From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk: 1.5.0 -> 1.5.3
Date: Thu, 12 Nov 2026 15:42:04 +0000
Message-ID: <586797.c6828221485@nixpkgs.nixlore.dev>
In-Reply-To: <586797@nixpkgs.nixlore.dev>
References: <586797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586797#issuecomment-6828221485
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586797`
Commit: [`3ec88135b473ad62ec2f511226789ec829ad11ba`](https://github.com/NixOS/nixpkgs/commit/3ec88135b473ad62ec2f511226789ec829ad11ba) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3ec88135b473ad62ec2f511226789ec829ad11ba..pull/586797/head))
Merge: [`e0737cb2f5fbb6ed641e2961726443aa1e1b33c6`](https://github.com/NixOS/nixpkgs/commit/e0737cb2f5fbb6ed641e2961726443aa1e1b33c6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43247066243/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/22xal5xs8skh52vg1769yhpwrxb7khlp-rustdesk-1.5.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x93qbalzqsdqn99xjkcc2m9wip7cakv3-rustdesk-1.5.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rustdesk

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rustdesk
