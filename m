From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wofi-power-menu: 0.2.9 -> 0.3.0
Date: Tue, 29 Jul 2025 14:42:46 +0000
Message-ID: <429369.c3132876940@nixpkgs.nixlore.dev>
In-Reply-To: <429369@nixpkgs.nixlore.dev>
References: <429369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429369#issuecomment-3132876940
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 429369`
Commit: [`771735756d08c29f665450b29bd70775987c2ca7`](https://github.com/NixOS/nixpkgs/commit/771735756d08c29f665450b29bd70775987c2ca7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/771735756d08c29f665450b29bd70775987c2ca7..pull/429369/head))
Merge: [`1c897c2722ad53878205f6bea554785e155890c8`](https://github.com/NixOS/nixpkgs/commit/1c897c2722ad53878205f6bea554785e155890c8)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16599199943

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-429369-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/l5dp0vy6sh3kd9i30pmxkkkgfbaf3p29-wofi-power-menu-0.3.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-429369-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8yy8i981an0kfzfia54sfgpq327b06s7-wofi-power-menu-0.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wofi-power-menu

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wofi-power-menu

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
