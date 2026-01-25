From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netgen: fix UB in Archive::operator&
Date: Sun, 25 Jan 2026 10:11:48 +0000
Message-ID: <483596.c3796387480@nixpkgs.nixlore.dev>
In-Reply-To: <483596@nixpkgs.nixlore.dev>
References: <483596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483596#issuecomment-3796387480
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 483596`
Commit: [`e1d94b474d82412240b890b1e05ae3a6e121af43`](https://github.com/NixOS/nixpkgs/commit/e1d94b474d82412240b890b1e05ae3a6e121af43) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e1d94b474d82412240b890b1e05ae3a6e121af43..pull/483596/head))
Merge: [`b57a984ee1bbd8dfc89ee965b3dc57e9019ce4fd`](https://github.com/NixOS/nixpkgs/commit/b57a984ee1bbd8dfc89ee965b3dc57e9019ce4fd)

Logs: https://github.com/qbisi/nixpkgs-review-gha/actions/runs/21330497167

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- netgen (python313Packages.netgen-mesher)
- python314Packages.netgen-mesher

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- netgen (python313Packages.netgen-mesher)
- python314Packages.netgen-mesher

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- netgen (python313Packages.netgen-mesher)
- python314Packages.netgen-mesher

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- netgen (python313Packages.netgen-mesher)
- python314Packages.netgen-mesher
