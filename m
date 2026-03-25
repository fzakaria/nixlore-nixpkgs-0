From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: 1.0.2 -> 1.1.0
Date: Wed, 25 Mar 2026 11:58:53 +0000
Message-ID: <503302.c4126016885@nixpkgs.nixlore.dev>
In-Reply-To: <503302@nixpkgs.nixlore.dev>
References: <503302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503302#issuecomment-4126016885
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503302`
Commit: [`84bf41e5cd7545bb163285dee4e3794e7e02ced1`](https://github.com/NixOS/nixpkgs/commit/84bf41e5cd7545bb163285dee4e3794e7e02ced1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/84bf41e5cd7545bb163285dee4e3794e7e02ced1..pull/503302/head))
Merge: [`4f99ab1cae2f0423b3e27c9a62d5478f78f2bd5e`](https://github.com/NixOS/nixpkgs/commit/4f99ab1cae2f0423b3e27c9a62d5478f78f2bd5e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23534382242

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503302-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4s2bv1j90jhhza9c130zpvwx6jxn0kma-freecad-1.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503302-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w22vn4ihvfv512x27szvp65axxdnfflr-freecad-1.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- freecad

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- freecad

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
