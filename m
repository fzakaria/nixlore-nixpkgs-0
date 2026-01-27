From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liboprf: fix aarch64-linux build
Date: Tue, 27 Jan 2026 07:20:47 +0000
Message-ID: <484236.r3709518300@nixpkgs.nixlore.dev>
In-Reply-To: <484236@nixpkgs.nixlore.dev>
References: <484236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484236#pullrequestreview-3709518300
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result for [#484236](https://github.com/NixOS/nixpkgs/pull/484236)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 484236`
Commit: [`c54890feeecb307819c0bbe63ec330a30cc62a20`](https://github.com/NixOS/nixpkgs/commit/c54890feeecb307819c0bbe63ec330a30cc62a20) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c54890feeecb307819c0bbe63ec330a30cc62a20..pull/484236/head))
Merge: [`b6d1594dd4283534c771e252c0e34069aab128b5`](https://github.com/NixOS/nixpkgs/commit/b6d1594dd4283534c771e252c0e34069aab128b5)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/21387577030

---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- libopaque
- liboprf
- pwdsphinx
- pwdsphinx.dist
- python313Packages.opaque
- python313Packages.opaque.dist
- python313Packages.pyoprf
- python313Packages.pyoprf.dist
- python314Packages.opaque
- python314Packages.opaque.dist
- python314Packages.pyoprf
- python314Packages.pyoprf.dist

---
### `aarch64-linux`

  :white_check_mark: 12 packages built:

- libopaque
- liboprf
- pwdsphinx
- pwdsphinx.dist
- python313Packages.opaque
- python313Packages.opaque.dist
- python313Packages.pyoprf
- python313Packages.pyoprf.dist
- python314Packages.opaque
- python314Packages.opaque.dist
- python314Packages.pyoprf
- python314Packages.pyoprf.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 6 packages built:

- libopaque
- liboprf
- python313Packages.opaque
- python313Packages.opaque.dist
- python314Packages.opaque
- python314Packages.opaque.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 6 packages built:

- libopaque
- liboprf
- python313Packages.opaque
- python313Packages.opaque.dist
- python314Packages.opaque
- python314Packages.opaque.dist

---

Looking good.

@NixOS/nixpkgs-merge-bot merge

Reviewed-by: eljamm <eljamm@users.noreply.github.com>
