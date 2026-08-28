From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_textual-speedups_0.2.1_=E2=86=92_0.2.1-unstable?= =?utf-8?q?-2026-04-08?=
Date: Fri, 28 Aug 2026 19:51:59 +0000
Message-ID: <557488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557488
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Package name

textual-speedups

### Upstream version

0.2.1-unstable-2026-04-08

### Nixpkgs version

0.2.1

### Changelog

https://github.com/willmcgugan/textual-speedups/commit/5f01ad052564ca1ac14ecf33a69c6d39be17a8af

### Additional context

https://github.com/willmcgugan/textual-speedups/commit/5f01ad052564ca1ac14ecf33a69c6d39be17a8af put the library under the MIT license, which would allow distribution of packages.  The desire for NixOS was to wait for the next release of textual-speedups, cf. https://github.com/NixOS/nixpkgs/pull/508679#issuecomment-4247067548.  Since that release is not happening, and https://github.com/willmcgugan/textual-speedups/issues/2#issuecomment-4211993078 does not appear to get any attention by the library maintainer, I would like to propose to update the NixOS package to a VCS snapshot that includes the open source license, so that NixOS can finally build and distribute binary packages.

### Notify maintainers

@GaetanLepage

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/557488
