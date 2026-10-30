From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptomator: 1.19.2 -> 1.19.6
Date: Fri, 30 Oct 2026 22:41:58 +0000
Message-ID: <548135.c6535040577@nixpkgs.nixlore.dev>
In-Reply-To: <548135@nixpkgs.nixlore.dev>
References: <548135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548135#issuecomment-6535040577
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 548135`
Commit: [`5cf09cbb22f339d93e8d2d2262f3e87feeb33bed`](https://github.com/NixOS/nixpkgs/commit/5cf09cbb22f339d93e8d2d2262f3e87feeb33bed) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5cf09cbb22f339d93e8d2d2262f3e87feeb33bed..pull/548135/head))
Merge: [`1d2e34e9614951c088400f18c952d6cdb9be3a75`](https://github.com/NixOS/nixpkgs/commit/1d2e34e9614951c088400f18c952d6cdb9be3a75)

Logs: https://github.com/bachp/nixpkgs-review-gha/actions/runs/41139351389/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://bachp-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    bachp-nixpkgs-review-gha.cachix.org-1:CI/v+Fc0RnhFck42q60eNjzTJ2fp6HglnI75SuE4PeY=
  ' \
  /nix/store/44yy0b5gzk9iw25hlf6i6aw58dw9lzvl-cryptomator-1.19.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cryptomator

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
