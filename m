From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.05] wofi-power-menu: 0.2.9 -> 0.3.0
Date: Tue, 29 Jul 2025 18:34:01 +0000
Message-ID: <429428.c3133617700@nixpkgs.nixlore.dev>
In-Reply-To: <429428@nixpkgs.nixlore.dev>
References: <429428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429428#issuecomment-3133617700
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 429428`
Commit: [`04e4bcd5da34e8c06abb8912184d3815d20bd990`](https://github.com/NixOS/nixpkgs/commit/04e4bcd5da34e8c06abb8912184d3815d20bd990) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/04e4bcd5da34e8c06abb8912184d3815d20bd990..pull/429428/head))
Merge: [`86533df9bc9ff28b25b2ae0277d2a6b1bc2addf3`](https://github.com/NixOS/nixpkgs/commit/86533df9bc9ff28b25b2ae0277d2a6b1bc2addf3)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16604281505

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-429428-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4pndfc0hl1zyjfpxdhqk35d6c2k0lhbg-wofi-power-menu-0.3.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-429428-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2595qcgjiy52y8avr7j5i06fk7n84w61-wofi-power-menu-0.3.0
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
