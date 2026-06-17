From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jffi: 1.3.13 -> 1.3.15
Date: Wed, 17 Jun 2026 21:27:28 +0000
Message-ID: <532789.c4735704496@nixpkgs.nixlore.dev>
In-Reply-To: <532789@nixpkgs.nixlore.dev>
References: <532789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532789#issuecomment-4735704496
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`844ab1c`](https://github.com/Defelo/nixpkgs-review-gha/commit/844ab1c54c7b3c8d96fcf2c4c82185e2f2634d98))

Command: `nixpkgs-review pr 532789`
Commit: [`f7a123ebc8bfc1e5bb6ced26842ea761de3c04d7`](https://github.com/NixOS/nixpkgs/commit/f7a123ebc8bfc1e5bb6ced26842ea761de3c04d7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f7a123ebc8bfc1e5bb6ced26842ea761de3c04d7..pull/532789/head))
Merge: [`3c06b0ede028154f4cd0a98393bec673f94eebfe`](https://github.com/NixOS/nixpkgs/commit/3c06b0ede028154f4cd0a98393bec673f94eebfe)

Logs: https://github.com/bachp/nixpkgs-review-gha/actions/runs/27720576535/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://bachp-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    bachp-nixpkgs-review-gha.cachix.org-1:CI/v+Fc0RnhFck42q60eNjzTJ2fp6HglnI75SuE4PeY=
  ' \
  /nix/store/l5d1bvny0dfcpbsaxbi492dhj0h1277d-jffi-1.3.15
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://bachp-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    bachp-nixpkgs-review-gha.cachix.org-1:CI/v+Fc0RnhFck42q60eNjzTJ2fp6HglnI75SuE4PeY=
  ' \
  /nix/store/41qf8hl4ad10v5akym18lbsxid7f0lcf-jffi-1.3.15
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jffi

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jffi

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
