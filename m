From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] dn42-registry-wizard: 0.4.17 -> 0.4.19
Date: Wed, 01 Apr 2026 12:08:39 +0000
Message-ID: <505675.c4169628084@nixpkgs.nixlore.dev>
In-Reply-To: <505675@nixpkgs.nixlore.dev>
References: <505675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505675#issuecomment-4169628084
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 505675`
Commit: [`1cca96795031583b98fd4c5d4019a7f0861962d6`](https://github.com/NixOS/nixpkgs/commit/1cca96795031583b98fd4c5d4019a7f0861962d6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1cca96795031583b98fd4c5d4019a7f0861962d6..pull/505675/head))
Merge: [`d5c8fef88cf7956bd2c82731811a182a796c934e`](https://github.com/NixOS/nixpkgs/commit/d5c8fef88cf7956bd2c82731811a182a796c934e)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/23847543595

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-505675-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/i31lic21d9ln21kfij7j038xj3p91qbj-dn42-registry-wizard-0.4.19
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dn42-registry-wizard
