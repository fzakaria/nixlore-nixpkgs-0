From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [26.05] karakeep: 0.32.0 -> 0.33.0
Date: Sun, 04 Oct 2026 19:30:59 +0000
Message-ID: <570007.c5983598594@nixpkgs.nixlore.dev>
In-Reply-To: <570007@nixpkgs.nixlore.dev>
References: <570007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570007#issuecomment-5983598594
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 570007`
Commit: [`49507e84e18ed3489756e902d04921a92e1d1fa0`](https://github.com/NixOS/nixpkgs/commit/49507e84e18ed3489756e902d04921a92e1d1fa0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/49507e84e18ed3489756e902d04921a92e1d1fa0..pull/570007/head))
Merge: [`fdb29c915e0497b252f90c623f7ee0adc8885c5f`](https://github.com/NixOS/nixpkgs/commit/fdb29c915e0497b252f90c623f7ee0adc8885c5f)

Logs: https://github.com/bachp/nixpkgs-review-gha/actions/runs/37227828321/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://bachp-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    bachp-nixpkgs-review-gha.cachix.org-1:CI/v+Fc0RnhFck42q60eNjzTJ2fp6HglnI75SuE4PeY=
  ' \
  /nix/store/gc66gbr42vaxclf2a4xhamvj1bf4hq2j-karakeep-0.33.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://bachp-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    bachp-nixpkgs-review-gha.cachix.org-1:CI/v+Fc0RnhFck42q60eNjzTJ2fp6HglnI75SuE4PeY=
  ' \
  /nix/store/90ycb4m8g7xmhgm15h3k1qxly5dg1rdn-karakeep-0.33.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- karakeep

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- karakeep

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
