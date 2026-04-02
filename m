From: "atomicptr" <atomicptr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_tree-sitter_0.25.10_=E2=86=92_0.26.8?=
Date: Thu, 02 Apr 2026 10:49:32 +0000
Message-ID: <505982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505982
X-GitHub-Login: atomicptr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Package name

tree-sitter

### Upstream version

0.26.8

### Nixpkgs version

0.25.10

### Changelog

https://github.com/tree-sitter/tree-sitter/compare/v0.25.10...v0.26.8

### Additional context

This was previously attempted at https://github.com/NixOS/nixpkgs/pull/482787 and later reverted with https://github.com/NixOS/nixpkgs/pull/491346

But now that neovim 0.12 is in unstable maybe its a good time to update it again

Especially since [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) seems to now require the tree sitter cli to be at at least 0.26.1

### Notify maintainers

@Profpatsch @uncenter @amaanq

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505982
