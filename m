From: "r6915ee" <r6915ee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_haxe_4.3.6_=E2=86=92_4.3.7?=
Date: Sat, 01 Nov 2025 21:47:59 +0000
Message-ID: <457643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457643
X-GitHub-Login: r6915ee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Package name

haxe

### Upstream version

4.3.7

### Nixpkgs version

4.3.6

### Changelog

https://github.com/HaxeFoundation/haxe/releases/tag/4.3.7

### Additional context

The bugfix release fixes a compiler hang and now prefers using `-w` flags to control warnings instead of defines. There is also a [change to the bundled Haxelib that fixes a hang when attempting a large Git library installation](https://github.com/HaxeFoundation/haxelib/releases/tag/4.1.1).

### Notify maintainers

@MarcWeber @locallycompact @l0go @bwkam

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/457643
