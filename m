From: "0xB10C" <0xB10C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_cjdns_21.4_=E2=86=92_22.1?=
Date: Thu, 17 Jul 2025 14:01:17 +0000
Message-ID: <426112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426112
X-GitHub-Login: 0xB10C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Package name

cjdns

### Upstream version

22.1

### Nixpkgs version

21.4

### Changelog

https://github.com/cjdelisle/cjdns/blob/master/CHANGELOG.md#version-221---seedy

### Additional context

The dependency on Python 3.9 (see https://github.com/NixOS/nixpkgs/commit/46a6dcc36583e5ca101da2d8d8513ca2f7aa8147) in v21.4 seems to have been removed with cjdns v22 (see https://github.com/cjdelisle/cjdns/blob/master/CHANGELOG.md#major-changes-1 5.). However, I've not been able to build v22.1 yet. Maybe someone else has more luck with it.

### Notify maintainers


@ehmry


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
GitHub: https://github.com/NixOS/nixpkgs/issues/426112
