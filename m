From: "wjkoh" <wjkoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_macfuse-stubs_4.8.0_=E2=86=92_5.1.3?=
Date: Tue, 27 Jan 2026 00:53:43 +0000
Message-ID: <484247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484247
X-GitHub-Login: wjkoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Package name

macfuse-stubs

### Upstream version

5.1.3

### Nixpkgs version

4.8.0

### Changelog

https://github.com/macfuse/macfuse/compare/macfuse-4.8.0...macfuse-5.1.3

### Additional context

I am unable to install sshfs because macfuse-stubs 4.8.0 is failing to install correctly on macOS Sequoia 15.7.1. It appears that several stability fixes for macOS 15 have been released since version 4.8.0: https://github.com/macfuse/macfuse/releases?q=15&expanded=true

### Notify maintainers

@midchildan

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
GitHub: https://github.com/NixOS/nixpkgs/issues/484247
