From: "Ambossmann" <Ambossmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.srctools: fix build failure due to meson-python & pythoncapi-compat
Date: Tue, 24 Feb 2026 23:49:28 +0000
Message-ID: <493800.r3851102637@nixpkgs.nixlore.dev>
In-Reply-To: <493800@nixpkgs.nixlore.dev>
References: <493800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493800#pullrequestreview-3851102637
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes look good to me and everything builds.

---

## `nixpkgs-review` result for [#493800](https://github.com/NixOS/nixpkgs/pull/493800)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 493800`
Commit: [`27668c34c63b19578a3503200a09248c1547541e`](https://github.com/NixOS/nixpkgs/commit/27668c34c63b19578a3503200a09248c1547541e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/27668c34c63b19578a3503200a09248c1547541e..pull/493800/head))
Merge: [`4e1cac68b8ff700e8aec9e6c3a12237a18e9eb37`](https://github.com/NixOS/nixpkgs/commit/4e1cac68b8ff700e8aec9e6c3a12237a18e9eb37)

Logs: https://github.com/Ambossmann/nixpkgs-review-gha/actions/runs/22374324807

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.srctools
- python313Packages.srctools.dist
- python314Packages.srctools
- python314Packages.srctools.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.srctools
- python313Packages.srctools.dist
- python314Packages.srctools
- python314Packages.srctools.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.srctools
- python313Packages.srctools.dist
- python314Packages.srctools
- python314Packages.srctools.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.srctools
- python313Packages.srctools.dist
- python314Packages.srctools
- python314Packages.srctools.dist

Reviewed-by: Ambossmann <Ambossmann@users.noreply.github.com>
