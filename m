From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gildas: 20261001_a -> 20261101_a
Date: Thu, 12 Nov 2026 20:01:45 +0000
Message-ID: <586739.c6834507880@nixpkgs.nixlore.dev>
In-Reply-To: <586739@nixpkgs.nixlore.dev>
References: <586739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586739#issuecomment-6834507880
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586739`
Commit: [`a76caa9490ba2760507c64ab1ad12fe71f17b952`](https://github.com/NixOS/nixpkgs/commit/a76caa9490ba2760507c64ab1ad12fe71f17b952) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a76caa9490ba2760507c64ab1ad12fe71f17b952..pull/586739/head))
Merge: [`77c78d43cb256b6e35de1907679cf32295cd1cfb`](https://github.com/NixOS/nixpkgs/commit/77c78d43cb256b6e35de1907679cf32295cd1cfb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43288389453/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9rxqasz4cgyx4sbivrsh4k0yl5pgaha3-gildas-20261101_a
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d3xv1rjd10akjs8cr3hcpgqrwns2rgws-gildas-20261101_a
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/is7f6jlnffkkm6nyk2rvdw2vmmnfq9f4-gildas-20261101_a
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gildas

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gildas

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gildas
