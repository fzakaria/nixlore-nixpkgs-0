From: "MultisampledNight" <MultisampledNight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_qpdf_11.10.1_=E2=86=92_12.2.0?=
Date: Thu, 04 Sep 2025 12:53:57 +0000
Message-ID: <440149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440149
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Package name

qpdf

### Upstream version

12.2.0

### Nixpkgs version

11.10.1

### Changelog

https://qpdf.readthedocs.io/en/stable/release-notes.html

### Additional context

https://github.com/NixOS/nixpkgs/pull/405477 and https://github.com/NixOS/nixpkgs/pull/391343 already tried updating; both were blocked by pdfmixtool (and possibly other failures, not sure). Idea to avoid mass-rebuilds: Introduce qpdf_12 for now, let's see how other upstreams move.

### Notify maintainers

[[Package has no maintainers](https://github.com/NixOS/nixpkgs/blob/d0fc30899600b9b3466ddb260fd83deb486c32f1/pkgs/by-name/qp/qpdf/package.nix#L91) -- no one to ping hence.]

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
GitHub: https://github.com/NixOS/nixpkgs/issues/440149
