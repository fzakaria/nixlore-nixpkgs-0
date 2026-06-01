From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] livebook: 0.18.6 -> 0.19.8; fix build
Date: Mon, 01 Jun 2026 14:35:49 +0000
Message-ID: <526728.c4593594609@nixpkgs.nixlore.dev>
In-Reply-To: <526728@nixpkgs.nixlore.dev>
References: <526728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526728#issuecomment-4593594609
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 526728`
Commit: [`5dd42aa55e30aa30d13dc557c86d49166e9bc8ad`](https://github.com/NixOS/nixpkgs/commit/5dd42aa55e30aa30d13dc557c86d49166e9bc8ad) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5dd42aa55e30aa30d13dc557c86d49166e9bc8ad..pull/526728/head))
Merge: [`2a7c978d2448137ffd05f0d52bd499b16240dca1`](https://github.com/NixOS/nixpkgs/commit/2a7c978d2448137ffd05f0d52bd499b16240dca1)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/26759754290

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- beam29Packages.livebook
- beamMinimal29Packages.livebook

  :white_check_mark: 4 packages built:

- beam27Packages.livebook
- beam28Packages.livebook
- beamMinimal27Packages.livebook
- livebook (beamMinimal28Packages.livebook)

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- beam29Packages.livebook
- beamMinimal29Packages.livebook

  :white_check_mark: 4 packages built:

- beam27Packages.livebook
- beam28Packages.livebook
- beamMinimal27Packages.livebook
- livebook (beamMinimal28Packages.livebook)

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- beam29Packages.livebook
- beamMinimal29Packages.livebook

  :white_check_mark: 4 packages built:

- beam27Packages.livebook
- beam28Packages.livebook
- beamMinimal27Packages.livebook
- livebook (beamMinimal28Packages.livebook)

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- beam29Packages.livebook
- beamMinimal29Packages.livebook

  :white_check_mark: 4 packages built:

- beam27Packages.livebook
- beam28Packages.livebook
- beamMinimal27Packages.livebook
- livebook (beamMinimal28Packages.livebook)
