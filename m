From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.altgraph: modernize, enables tests
Date: Mon, 20 Jul 2026 13:58:04 +0000
Message-ID: <543367.c5023071904@nixpkgs.nixlore.dev>
In-Reply-To: <543367@nixpkgs.nixlore.dev>
References: <543367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543367#issuecomment-5023071904
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 543367`
Commit: [`f3a8a6cf07e84777c033200a9f5f84c46df05b22`](https://github.com/NixOS/nixpkgs/commit/f3a8a6cf07e84777c033200a9f5f84c46df05b22) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f3a8a6cf07e84777c033200a9f5f84c46df05b22..pull/543367/head))
Merge: [`2b796b4198bfa1dcd377a03d8364c2f55099e863`](https://github.com/NixOS/nixpkgs/commit/2b796b4198bfa1dcd377a03d8364c2f55099e863)

Triggered by @NickCao (15247171)
Logs: https://github.com/NickCao/nixpkgs-review-gha/actions/runs/29748209463/attempts/1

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
