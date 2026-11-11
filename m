From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockpit-machines: 359 -> 360
Date: Wed, 11 Nov 2026 10:41:54 +0000
Message-ID: <586475.c6793659762@nixpkgs.nixlore.dev>
In-Reply-To: <586475@nixpkgs.nixlore.dev>
References: <586475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586475#issuecomment-6793659762
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586475`
Commit: [`06314df68c5e555189609c3b8616c38d0d37bf33`](https://github.com/NixOS/nixpkgs/commit/06314df68c5e555189609c3b8616c38d0d37bf33) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/06314df68c5e555189609c3b8616c38d0d37bf33..pull/586475/head))
Merge: [`bbe1d2f90cec39aca378c5792874b69c03109569`](https://github.com/NixOS/nixpkgs/commit/bbe1d2f90cec39aca378c5792874b69c03109569)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43005418169/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/94a2bgjdqwrj6k8309gi5wigsrr1fwva-cockpit-machines-360
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n4lp26s8zqjhzf5zxcwk1kk1b2mkbwq4-cockpit-machines-360
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cockpit-machines

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cockpit-machines
