From: "joeljosephreji" <joeljosephreji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_bibletime_3.0.3_=E2=86=92_3.1.1?=
Date: Thu, 07 Aug 2025 06:34:18 +0000
Message-ID: <431665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431665
X-GitHub-Login: joeljosephreji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Package name

bibletime

### Upstream version

3.1.1

### Nixpkgs version

25.11

### Changelog

Changes since 3.1.0:      Fixed a compatibility issue causing BibleTime to loop on startup consuming all memory and crashing when reading configuration files written by previous versions of BibleTime based on Qt5.     Fixed compilation against Sword 1.8.1. The BibleTime Team is pleased to announce the release of BibleTime 3.1.0, marking the first stable version in the 3.1 series. This update introduces support for the Qt6 toolkit, ensuring better compatibility with modern systems.  Since version 3.0.0, over 1600 commits have been made, focusing primarily on maintenance, stability and overall code quality improvements. Users still on the 3.0 series are strongly encouraged to upgrade, as the 3.0 series is no longer supported.  Platform Support Updates:      Windows: A Windows installer is not available for this release, but we are actively working on providing one in future updates of the 3.1 series.     macOS: Unfortunately, due to technical and licensing challenges, along with limited developer resources, the 3.1 series will not be packaged for macOS.     linux: A flatpak is available at flathub.org. A snap is available at snapcraft.io.

### Additional context

_No response_

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/431665
