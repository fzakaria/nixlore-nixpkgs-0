From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.altgraph: modernize, enables tests
Date: Sat, 22 Aug 2026 21:08:39 +0000
Message-ID: <543367.c5382608948@nixpkgs.nixlore.dev>
In-Reply-To: <543367@nixpkgs.nixlore.dev>
References: <543367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543367#issuecomment-5382608948
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 543367`
Commit: [`5f67422ad9bcfe2a99da5ab47c68fac2823c8aa9`](https://github.com/NixOS/nixpkgs/commit/5f67422ad9bcfe2a99da5ab47c68fac2823c8aa9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5f67422ad9bcfe2a99da5ab47c68fac2823c8aa9..pull/543367/head))
Merge: [`b94ddcf749b32a099bff711ea7e810771eed0e91`](https://github.com/NixOS/nixpkgs/commit/b94ddcf749b32a099bff711ea7e810771eed0e91)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/32598504234/attempts/1

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- friture
- inventree-part-import
- pixelflasher
- pyfa
- python313Packages.isocodes
- python313Packages.pyinstaller
- python314Packages.isocodes
- python314Packages.pyinstaller

  :white_check_mark: 4 packages built:

- python313Packages.altgraph
- python313Packages.macholib
- python314Packages.altgraph
- python314Packages.macholib

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- friture
- inventree-part-import
- pixelflasher
- pyfa
- python313Packages.isocodes
- python313Packages.pyinstaller
- python314Packages.isocodes
- python314Packages.pyinstaller

  :white_check_mark: 4 packages built:

- python313Packages.altgraph
- python313Packages.macholib
- python314Packages.altgraph
- python314Packages.macholib

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python313Packages.pyinstaller
- python314Packages.pyinstaller

  :white_check_mark: 4 packages built:

- python313Packages.altgraph
- python313Packages.macholib
- python314Packages.altgraph
- python314Packages.macholib
