From: "MCSeekeri" <MCSeekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umbriel: 0-unstable-2026-10-16 -> 0-unstable-2026-11-03
Date: Tue, 03 Nov 2026 03:27:53 +0000
Message-ID: <582525.c6594683093@nixpkgs.nixlore.dev>
In-Reply-To: <582525@nixpkgs.nixlore.dev>
References: <582525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582525#issuecomment-6594683093
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 582525`
Commit: [`a1ef41535e276409d270ab4972cb8daf13366e1e`](https://github.com/NixOS/nixpkgs/commit/a1ef41535e276409d270ab4972cb8daf13366e1e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a1ef41535e276409d270ab4972cb8daf13366e1e..pull/582525/head))
Merge: [`25c04d841d4bad168b40e4499a2504e0b2e9b0d1`](https://github.com/NixOS/nixpkgs/commit/25c04d841d4bad168b40e4499a2504e0b2e9b0d1)

Logs: https://github.com/MCSeekeri/nixpkgs-review-gha/actions/runs/41570503483/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://naomi.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    naomi.cachix.org-1:hxey2ZitN/9pXiP9hPiZfCI+jzd4jJiaTzJQZIfaj9o=
  ' \
  /nix/store/0wzr7albnywrgjjg8xqvdm42xs1wh4l7-umbriel-0-unstable-2026-11-03
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://naomi.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    naomi.cachix.org-1:hxey2ZitN/9pXiP9hPiZfCI+jzd4jJiaTzJQZIfaj9o=
  ' \
  /nix/store/5c6s1kzcx0k80ja32pln3n1bc8lyyyq6-umbriel-0-unstable-2026-11-03
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- umbriel

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- umbriel

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
