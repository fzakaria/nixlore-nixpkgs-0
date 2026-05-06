From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.affinegap: Revert "1.12 -> 2"
Date: Wed, 06 May 2026 02:31:35 +0000
Message-ID: <517093.c4384661166@nixpkgs.nixlore.dev>
In-Reply-To: <517093@nixpkgs.nixlore.dev>
References: <517093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517093#issuecomment-4384661166
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517093`
Commit: [`8e03288f3955fb2bb93bb3d92e3023c85c960ac1`](https://github.com/NixOS/nixpkgs/commit/8e03288f3955fb2bb93bb3d92e3023c85c960ac1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8e03288f3955fb2bb93bb3d92e3023c85c960ac1..pull/517093/head))
Merge: [`7b5caf842eebb23a01b14f99cb5418788df87c7e`](https://github.com/NixOS/nixpkgs/commit/7b5caf842eebb23a01b14f99cb5418788df87c7e)

Logs: https://github.com/daniel-fahey/nixpkgs-review-gha/actions/runs/25413212578

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.dedupe
- python313Packages.dedupe.dist
- python314Packages.dedupe
- python314Packages.dedupe.dist

  :white_check_mark: 4 packages built:

- python313Packages.affinegap
- python313Packages.affinegap.dist
- python314Packages.affinegap
- python314Packages.affinegap.dist

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.dedupe
- python313Packages.dedupe.dist
- python314Packages.dedupe
- python314Packages.dedupe.dist

  :white_check_mark: 4 packages built:

- python313Packages.affinegap
- python313Packages.affinegap.dist
- python314Packages.affinegap
- python314Packages.affinegap.dist

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python313Packages.dedupe
- python313Packages.dedupe.dist
- python314Packages.dedupe
- python314Packages.dedupe.dist

  :white_check_mark: 4 packages built:

- python313Packages.affinegap
- python313Packages.affinegap.dist
- python314Packages.affinegap
- python314Packages.affinegap.dist
