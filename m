From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_goofcord:_2.2.1_=E2=86=92_2.3.0?=
Date: Sat, 08 Aug 2026 10:18:31 +0000
Message-ID: <549255.c5225674771@nixpkgs.nixlore.dev>
In-Reply-To: <549255@nixpkgs.nixlore.dev>
References: <549255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549255#issuecomment-5225674771
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#549255](https://github.com/NixOS/nixpkgs/pull/549255)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 549255`
Commit: [`c01c1a32da9040f6d3c0c13489e822847d2a2e84`](https://github.com/NixOS/nixpkgs/commit/c01c1a32da9040f6d3c0c13489e822847d2a2e84) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c01c1a32da9040f6d3c0c13489e822847d2a2e84..pull/549255/head))
Merge: [`a8e2219fdb3aeebc9fb3ee0f72b68d873f252fe3`](https://github.com/NixOS/nixpkgs/commit/a8e2219fdb3aeebc9fb3ee0f72b68d873f252fe3)

Logs: https://github.com/ShowhyT/nixpkgs-review-gha/actions/runs/31252323833/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/crn1c346dax7db15azrhlci34ylnhc7i-goofcord-2.3.0 \
  /nix/store/70qzpap9phhwz897rkxfv811nwy5033p-config-nix-unit
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/mbp20l3kvidlw8ms9px3hs5ihhmr8rvy-config-nix-unit \
  /nix/store/jcr8rnhswyz5c0qc0zziszpmzqafpd28-goofcord-2.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- goofcord
- tests.config-nix-unit

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- goofcord
- tests.config-nix-unit
