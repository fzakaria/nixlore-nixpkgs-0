From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.libpysal: 4.14.1 -> 4.15.0
Date: Wed, 15 Jul 2026 21:11:26 +0000
Message-ID: <541499.c4985310568@nixpkgs.nixlore.dev>
In-Reply-To: <541499@nixpkgs.nixlore.dev>
References: <541499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541499#issuecomment-4985310568
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 541499`
Commit: [`6b30b8782c257c931cc0fd8ab23913bc746a306a`](https://github.com/NixOS/nixpkgs/commit/6b30b8782c257c931cc0fd8ab23913bc746a306a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6b30b8782c257c931cc0fd8ab23913bc746a306a..pull/541499/head))
Merge: [`742657e3da5b3c9378b704e4e4f566747a354d58`](https://github.com/NixOS/nixpkgs/commit/742657e3da5b3c9378b704e4e4f566747a354d58)

Triggered by @sikmir (688044)
Logs: https://github.com/sikmir/nixpkgs-review-gha/actions/runs/29450584922/attempts/1

---
### `x86_64-linux`
:x: 6 packages failed to build:

- python313Packages.inequality
- python313Packages.mapclassify
- python313Packages.momepy
- python314Packages.inequality
- python314Packages.mapclassify
- python314Packages.momepy
:white_check_mark: 2 packages built:

- python313Packages.libpysal
- python314Packages.libpysal

---
### `aarch64-linux`
:x: 6 packages failed to build:

- python313Packages.inequality
- python313Packages.mapclassify
- python313Packages.momepy
- python314Packages.inequality
- python314Packages.mapclassify
- python314Packages.momepy
:white_check_mark: 2 packages built:

- python313Packages.libpysal
- python314Packages.libpysal

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 8 packages built:

- python313Packages.inequality
- python313Packages.libpysal
- python313Packages.mapclassify
- python313Packages.momepy
- python314Packages.inequality
- python314Packages.libpysal
- python314Packages.mapclassify
- python314Packages.momepy
