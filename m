From: "nadja-y" <nadja-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lean4, leanPackages.lean4: fix darwin build
Date: Fri, 05 Jun 2026 08:05:35 +0000
Message-ID: <528202.c4629452583@nixpkgs.nixlore.dev>
In-Reply-To: <528202@nixpkgs.nixlore.dev>
References: <528202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528202#issuecomment-4629452583
X-GitHub-Login: nadja-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528202`
Commit: [`03752ca7cad3ff83007b72e4020c9a9a8d7eed9f`](https://github.com/NixOS/nixpkgs/commit/03752ca7cad3ff83007b72e4020c9a9a8d7eed9f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/03752ca7cad3ff83007b72e4020c9a9a8d7eed9f..pull/528202/head))
Merge: [`dfe088ad696c34ff0294998c9a238fa7467ba39d`](https://github.com/NixOS/nixpkgs/commit/dfe088ad696c34ff0294998c9a238fa7467ba39d)

Logs: https://github.com/nadja-y/nixpkgs-review-gha/actions/runs/26994440406

---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 12 packages built:

- lean4
- leanPackages.Cli
- leanPackages.LeanSearchClient
- leanPackages.Qq
- leanPackages.aesop
- leanPackages.batteries
- leanPackages.importGraph
- leanPackages.lean4
- leanPackages.mathlib__archive
- leanPackages.plausible
- leanPackages.proofwidgets
- tests.lake.weak-minimax
