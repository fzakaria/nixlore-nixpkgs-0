From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jffi: 1.3.15 -> 1.4.1
Date: Sun, 20 Sep 2026 13:18:09 +0000
Message-ID: <565220.c5750046360@nixpkgs.nixlore.dev>
In-Reply-To: <565220@nixpkgs.nixlore.dev>
References: <565220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565220#issuecomment-5750046360
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d5406bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/d5406bd898086f9664e811afd875cd573ad6f860))

Command: `nixpkgs-review pr 565220`
Commit: [`551c629830bdae211d6bd5dc64e62292e0dc4622`](https://github.com/NixOS/nixpkgs/commit/551c629830bdae211d6bd5dc64e62292e0dc4622) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/551c629830bdae211d6bd5dc64e62292e0dc4622..pull/565220/head))
Merge: [`b00bd65b43b9387e988fa7d98ced4b56d1e42b83`](https://github.com/NixOS/nixpkgs/commit/b00bd65b43b9387e988fa7d98ced4b56d1e42b83)

Logs: https://github.com/bachp/nixpkgs-review-gha/actions/runs/35512893135/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://bachp-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    bachp-nixpkgs-review-gha.cachix.org-1:CI/v+Fc0RnhFck42q60eNjzTJ2fp6HglnI75SuE4PeY=
  ' \
  /nix/store/csqf0vvg4bc5c6gxsjsz7ndmvaaccz1h-jffi-1.4.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://bachp-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    bachp-nixpkgs-review-gha.cachix.org-1:CI/v+Fc0RnhFck42q60eNjzTJ2fp6HglnI75SuE4PeY=
  ' \
  /nix/store/0am1dd7dy7clvy24l4qyikl1fy0gim8p-jffi-1.4.1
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
