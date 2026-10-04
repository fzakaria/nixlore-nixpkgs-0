From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tt-flash: 4.0.0 -> 4.1.0
Date: Sun, 04 Oct 2026 08:03:29 +0000
Message-ID: <570088.c5977938237@nixpkgs.nixlore.dev>
In-Reply-To: <570088@nixpkgs.nixlore.dev>
References: <570088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570088#issuecomment-5977938237
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b480692`](https://github.com/Defelo/nixpkgs-review-gha/commit/b480692dc596f1b9524f66d7cf50dbfcd533fae9))

Command: `nixpkgs-review pr 570088`
Commit: [`40663775dcda8400f05b38d83f754f58f0c6fc63`](https://github.com/NixOS/nixpkgs/commit/40663775dcda8400f05b38d83f754f58f0c6fc63) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/40663775dcda8400f05b38d83f754f58f0c6fc63..pull/570088/head))
Merge: [`75007d1837f16b3793b4b651d3a766e0e7849c13`](https://github.com/NixOS/nixpkgs/commit/75007d1837f16b3793b4b651d3a766e0e7849c13)

Logs: https://github.com/liberodark/nixpkgs-review-gha/actions/runs/37187158311/attempts/1

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- tt-smi
- tt-system-tools

  :white_check_mark: 5 packages built:

- python313Packages.pyluwen
- python314Packages.pyluwen
- python313Packages.tt-flash
- python314Packages.tt-flash
- tt-topology

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- tt-smi
- tt-system-tools

  :white_check_mark: 5 packages built:

- python314Packages.pyluwen
- python313Packages.pyluwen
- python313Packages.tt-flash
- python314Packages.tt-flash
- tt-topology

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 5 packages built:

- python313Packages.pyluwen
- python313Packages.tt-flash
- python314Packages.pyluwen
- python314Packages.tt-flash
- tt-topology
