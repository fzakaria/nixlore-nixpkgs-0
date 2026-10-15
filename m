From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvisio2svg: add riscv64-linux support
Date: Thu, 15 Oct 2026 08:20:23 +0000
Message-ID: <574268.c6187720276@nixpkgs.nixlore.dev>
In-Reply-To: <574268@nixpkgs.nixlore.dev>
References: <574268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574268#issuecomment-6187720276
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`af6a071`](https://github.com/Defelo/nixpkgs-review-gha/commit/af6a071a7258d67caa963aefd0b41aa6d9a38f9c))

Command: `nixpkgs-review pr 574268`
Commit: [`aa30d1f94e0abdde18b11d3f2fa11ccd4717ade6`](https://github.com/NixOS/nixpkgs/commit/aa30d1f94e0abdde18b11d3f2fa11ccd4717ade6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aa30d1f94e0abdde18b11d3f2fa11ccd4717ade6..pull/574268/head))
Merge: [`8c12fc60959813b46e37f4d19ad05afacbe64529`](https://github.com/NixOS/nixpkgs/commit/8c12fc60959813b46e37f4d19ad05afacbe64529)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/38704744404/attempts/1

Download packages from cache:

- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/4csbq7l1ndw89glnj8icxy1s99jq68b0-libvisio2svg-0.5.8 \
  /nix/store/43sfvhwnzz3rpwhhv6z6xriadx5yg6z3-libemf2svg-1.1.0
```
---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- libemf2svg
- libvisio2svg
