From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] wofi-power-menu: 0.3.0 -> 0.3.1, use makeBinaryWrapper
Date: Sat, 16 Aug 2025 15:36:20 +0000
Message-ID: <434258.c3193742392@nixpkgs.nixlore.dev>
In-Reply-To: <434258@nixpkgs.nixlore.dev>
References: <434258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434258#issuecomment-3193742392
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 434258`
Commit: [`8bf7ed0ce10e4690c71487bef7e1e120b157d2ab`](https://github.com/NixOS/nixpkgs/commit/8bf7ed0ce10e4690c71487bef7e1e120b157d2ab) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8bf7ed0ce10e4690c71487bef7e1e120b157d2ab..pull/434258/head))
Merge: [`7c372670a2fe0a62a840cba9bb517187f90eb35a`](https://github.com/NixOS/nixpkgs/commit/7c372670a2fe0a62a840cba9bb517187f90eb35a)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17010002208

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434258-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gwixm22iqsg8nw3vhvr30i8adrhx4rz9-wofi-power-menu-0.3.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434258-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/j2csyzapr8lfr9cbzxix5c4zf5qrxd0d-wofi-power-menu-0.3.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wofi-power-menu

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wofi-power-menu
