From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] js-beautify: 1.15.4 -> 2.0.3
Date: Fri, 30 Oct 2026 22:58:47 +0000
Message-ID: <538791.c6535283223@nixpkgs.nixlore.dev>
In-Reply-To: <538791@nixpkgs.nixlore.dev>
References: <538791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538791#issuecomment-6535283223
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 538791 --eval local`
Commit: [`870ed1103f080e153e24e82f501ca93c1b8f98b7`](https://github.com/NixOS/nixpkgs/commit/870ed1103f080e153e24e82f501ca93c1b8f98b7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/870ed1103f080e153e24e82f501ca93c1b8f98b7..pull/538791/head))
Merge: [`dbf81d8fd89ee5cfd229b713f81a068d491d6cbf`](https://github.com/NixOS/nixpkgs/commit/dbf81d8fd89ee5cfd229b713f81a068d491d6cbf)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41138997365/attempts/1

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
