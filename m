From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefoxpwa-unwrapped: add updateScript; 2.20.0 -> 2.20.1
Date: Mon, 19 Oct 2026 07:37:17 +0000
Message-ID: <575865.c6262159134@nixpkgs.nixlore.dev>
In-Reply-To: <575865@nixpkgs.nixlore.dev>
References: <575865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575865#issuecomment-6262159134
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575865`
Commit: [`c0f06f007056bb0fb5f309bdece8e6ccd25a0f6c`](https://github.com/NixOS/nixpkgs/commit/c0f06f007056bb0fb5f309bdece8e6ccd25a0f6c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c0f06f007056bb0fb5f309bdece8e6ccd25a0f6c..pull/575865/head))
Merge: [`1fcbd4898b0b130da4919e3f2433ad8d5f0e61ff`](https://github.com/NixOS/nixpkgs/commit/1fcbd4898b0b130da4919e3f2433ad8d5f0e61ff)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39215775645/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nd09gc8n3y7m0id2fv9nvi2xg2iki0sv-firefoxpwa-unwrapped-2.20.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1k1i4gr1cakzv94a95qxskm58likkfwf-firefoxpwa-unwrapped-2.20.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- firefoxpwa-unwrapped

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- firefoxpwa-unwrapped

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
