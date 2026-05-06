From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.habanero: adding missing dependencies
Date: Wed, 06 May 2026 17:42:11 +0000
Message-ID: <497160.c4390554776@nixpkgs.nixlore.dev>
In-Reply-To: <497160@nixpkgs.nixlore.dev>
References: <497160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497160#issuecomment-4390554776
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 497160`
Commit: [`a053f0a80a3d911369fe8475502b2d5aa539af18`](https://github.com/NixOS/nixpkgs/commit/a053f0a80a3d911369fe8475502b2d5aa539af18) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a053f0a80a3d911369fe8475502b2d5aa539af18..pull/497160/head))
Merge: [`38984f5114a2dd172b376db2da7a6cf0a94fbeb0`](https://github.com/NixOS/nixpkgs/commit/38984f5114a2dd172b376db2da7a6cf0a94fbeb0)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/25451010844

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- papis (python313Packages.papis)
- papis.dist (python313Packages.papis.dist)
- python313Packages.atomman
- python313Packages.atomman.dist

  :white_check_mark: 8 packages built:

- python313Packages.habanero
- python313Packages.habanero.dist
- python313Packages.potentials
- python313Packages.potentials.dist
- python314Packages.habanero
- python314Packages.habanero.dist
- python314Packages.potentials
- python314Packages.potentials.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- papis (python313Packages.papis)
- papis.dist (python313Packages.papis.dist)

  :white_check_mark: 10 packages built:

- python313Packages.atomman
- python313Packages.atomman.dist
- python313Packages.habanero
- python313Packages.habanero.dist
- python313Packages.potentials
- python313Packages.potentials.dist
- python314Packages.habanero
- python314Packages.habanero.dist
- python314Packages.potentials
- python314Packages.potentials.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- papis (python313Packages.papis)
- papis.dist (python313Packages.papis.dist)

  :white_check_mark: 10 packages built:

- python313Packages.atomman
- python313Packages.atomman.dist
- python313Packages.habanero
- python313Packages.habanero.dist
- python313Packages.potentials
- python313Packages.potentials.dist
- python314Packages.habanero
- python314Packages.habanero.dist
- python314Packages.potentials
- python314Packages.potentials.dist
