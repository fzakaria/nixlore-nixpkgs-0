From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] js-beautify: 1.15.4 -> 2.0.3
Date: Tue, 03 Nov 2026 07:32:04 +0000
Message-ID: <581927.c6597991329@nixpkgs.nixlore.dev>
In-Reply-To: <581927@nixpkgs.nixlore.dev>
References: <581927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581927#issuecomment-6597991329
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581927`
Commit: [`551ab2cb9d6877fd3854a7fbb51435f44472dfb1`](https://github.com/NixOS/nixpkgs/commit/551ab2cb9d6877fd3854a7fbb51435f44472dfb1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/551ab2cb9d6877fd3854a7fbb51435f44472dfb1..pull/581927/head))
Merge: [`ad1ffe36d46f03cb10b1a4bdbd767b00549897da`](https://github.com/NixOS/nixpkgs/commit/ad1ffe36d46f03cb10b1a4bdbd767b00549897da)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41595070311/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wpkbxabsdimmqx9b1bs28qph18v1b54p-js-beautify-2.0.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/36w1yx9jwmisyn8d16ymkd9lywpx4qn2-js-beautify-2.0.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sgwa34si1zgcw0q3ffy1z3d7svf6csks-js-beautify-2.0.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- js-beautify

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- js-beautify

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- js-beautify
