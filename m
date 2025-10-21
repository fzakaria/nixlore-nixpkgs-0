From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.correctionlib: reduce churn on compiler updates
Date: Tue, 21 Oct 2025 18:35:46 +0000
Message-ID: <451855.c3428734476@nixpkgs.nixlore.dev>
In-Reply-To: <451855@nixpkgs.nixlore.dev>
References: <451855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451855#issuecomment-3428734476
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 451855`
Commit: [`b2bb98561a98806f391c427bf46531b14c45a52f`](https://github.com/NixOS/nixpkgs/commit/b2bb98561a98806f391c427bf46531b14c45a52f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b2bb98561a98806f391c427bf46531b14c45a52f..pull/451855/head))
Merge: [`03c4630fa05dca0136482c2f4659507765a90527`](https://github.com/NixOS/nixpkgs/commit/03c4630fa05dca0136482c2f4659507765a90527)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/18693686515

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.coffea
- python312Packages.coffea.dist
- python313Packages.coffea
- python313Packages.coffea.dist

  :white_check_mark: 4 packages built:

- python312Packages.correctionlib
- python312Packages.correctionlib.dist
- python313Packages.correctionlib
- python313Packages.correctionlib.dist

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python312Packages.coffea
- python312Packages.coffea.dist
- python313Packages.coffea
- python313Packages.coffea.dist

  :white_check_mark: 4 packages built:

- python312Packages.correctionlib
- python312Packages.correctionlib.dist
- python313Packages.correctionlib
- python313Packages.correctionlib.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.coffea
- python312Packages.coffea.dist
- python313Packages.coffea
- python313Packages.coffea.dist

  :white_check_mark: 4 packages built:

- python312Packages.correctionlib
- python312Packages.correctionlib.dist
- python313Packages.correctionlib
- python313Packages.correctionlib.dist

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.coffea
- python312Packages.coffea.dist
- python313Packages.coffea
- python313Packages.coffea.dist

  :white_check_mark: 4 packages built:

- python312Packages.correctionlib
- python312Packages.correctionlib.dist
- python313Packages.correctionlib
- python313Packages.correctionlib.dist
