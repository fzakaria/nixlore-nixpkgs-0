From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgschema: 1.13.4 -> 1.14.1
Date: Thu, 12 Nov 2026 17:26:08 +0000
Message-ID: <587040.c6830883438@nixpkgs.nixlore.dev>
In-Reply-To: <587040@nixpkgs.nixlore.dev>
References: <587040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587040#issuecomment-6830883438
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587040`
Commit: [`85d8b225da14c3b0a1a884337e53c3f4f50d6ba4`](https://github.com/NixOS/nixpkgs/commit/85d8b225da14c3b0a1a884337e53c3f4f50d6ba4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/85d8b225da14c3b0a1a884337e53c3f4f50d6ba4..pull/587040/head))
Merge: [`803790f7898c0f2a8e4ca0949933f20090c85013`](https://github.com/NixOS/nixpkgs/commit/803790f7898c0f2a8e4ca0949933f20090c85013)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43254261204/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rxzb76ygb1fr1rqri767zm8aakdvhxz5-pgschema-1.14.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xxyxakk8gys7pk10l0vrl12mpyl6kdx1-pgschema-1.14.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hdfj8ykf4ljvq91w8l72wlba9gpll7cs-pgschema-1.14.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pgschema

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pgschema

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- pgschema
