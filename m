From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supabase-cli: 2.111.0 -> 2.122.0
Date: Mon, 02 Nov 2026 09:49:32 +0000
Message-ID: <554696.c6574072742@nixpkgs.nixlore.dev>
In-Reply-To: <554696@nixpkgs.nixlore.dev>
References: <554696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554696#issuecomment-6574072742
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 554696`
Commit: [`1787b1faeb0289689e24ce7e4921b06a5e288b3f`](https://github.com/NixOS/nixpkgs/commit/1787b1faeb0289689e24ce7e4921b06a5e288b3f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1787b1faeb0289689e24ce7e4921b06a5e288b3f..pull/554696/head))
Merge: [`ba44b3444e4ba2fa56a76181c26d6e2fec3c7c11`](https://github.com/NixOS/nixpkgs/commit/ba44b3444e4ba2fa56a76181c26d6e2fec3c7c11)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41422754428/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b4h6nv4i207rgg2l4ya45sd9xrzwhpcs-supabase-cli-2.122.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m0z5r8vd414g18xqmx7kb8zzv83fyqr5-supabase-cli-2.122.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9f8an00kp57j5g20hnf4rzavg4p23viz-supabase-cli-2.122.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- supabase-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- supabase-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- supabase-cli
