From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utm: 4.7.5 -> 5.0.8
Date: Sun, 18 Oct 2026 08:48:42 +0000
Message-ID: <575367.c6247859670@nixpkgs.nixlore.dev>
In-Reply-To: <575367@nixpkgs.nixlore.dev>
References: <575367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575367#issuecomment-6247859670
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575367`
Commit: [`dce0de676688dfa77408d6ba4c2598ba9b7d0482`](https://github.com/NixOS/nixpkgs/commit/dce0de676688dfa77408d6ba4c2598ba9b7d0482) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dce0de676688dfa77408d6ba4c2598ba9b7d0482..pull/575367/head))
Merge: [`58a0d3964f608dedbb10e67e3040bb165b99b728`](https://github.com/NixOS/nixpkgs/commit/58a0d3964f608dedbb10e67e3040bb165b99b728)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/39112558363/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/afsw4ss3xs8i2qp0rv176fh3n0dw4nhp-utm-5.0.8
```
---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- utm
