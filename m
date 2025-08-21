From: "Sir-DotJ" <Sir-DotJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_trilium-next-desktop_0.93.0_=E2=86=92_0.98.0?=
Date: Thu, 21 Aug 2025 14:38:38 +0000
Message-ID: <435589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435589
X-GitHub-Login: Sir-DotJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Package name

trilium-next-desktop

### Upstream version

0.98.0

### Nixpkgs version

0.93.0

### Changelog

https://github.com/TriliumNext/Trilium/releases

### Additional context

Current version is behind unstable, to the point where it prevented smooth migration from my previous OS.
Attempts to launch the application with the current document.db yields:

Error
The version of the database (232) is newer than what the application expects (229), which means that it was created by a newer and incompatible version of Trilium. Upgrade to the latest version of Trilium to resolve this issue.

On unstable current request is 0.97.2 → 0.98.0:
https://github.com/NixOS/nixpkgs/issues/434593

### Notify maintainers

@eliandoran
@FliegendeWurst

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
GitHub: https://github.com/NixOS/nixpkgs/issues/435589
