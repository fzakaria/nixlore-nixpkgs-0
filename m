From: "kodevalsky" <kodevalsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_Affine_0.21.6_=E2=86=92_0.25.5?=
Date: Mon, 24 Nov 2025 17:36:00 +0000
Message-ID: <464634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464634
X-GitHub-Login: kodevalsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Unstable (25.11)

### Package name

Affine

### Upstream version

0.25.5

### Nixpkgs version

0.21.6

### Changelog

https://github.com/toeverything/AFFiNE/releases/tag/v0.25.5

### Additional context

Hello,

I am kindly requesting an update for the Affine package. Currently the package ships with Electron version 35 which is EOL and when attempting installation, Nix throws a warning that this dependency is marked as insecure.

`error: Package ‘electron-35.7.5’ in /nix/store/rcsmdj802sk3w9l8m0b0bvdy0jiw2wgr-source/pkgs/development/tools/electron/binary/generic.nix:43 is marked as insecure, refusing to evaluate.`

### Notify maintainers

@xiaoxiangmoe 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

Hello,

To improve the accessibility and security of the Affine package, I am requesting an update to bump the version from 0.21.6 to 0.25.5. The Electron 35 shipped with the current package is EOL and Nix throws a warning that the dependency is insecure.

Best Regards


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/464634
