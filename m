From: "ilovelinux" <ilovelinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_python3Packages.time-machine_3.2.0_=E2=86=92_3.?= =?utf-8?q?5.1?=
Date: Wed, 23 Sep 2026 14:06:46 +0000
Message-ID: <566210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566210
X-GitHub-Login: ilovelinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Package name

python3Packages.time-machine

### Upstream version

3.5.1

### Nixpkgs version

3.2.0

### Changelog

https://time-machine.readthedocs.io/en/latest/changelog.html

### Additional context

`python315Packages.time-machine` fails because:
- Support has been added with v`3.3.0`[^c] through https://github.com/adamchainz/time-machine/pull/631.
- Wheels have been added with v`3.4.0`[^c2] through https://github.com/adamchainz/time-machine/pull/655.

Depends on:
- https://github.com/NixOS/nixpkgs/issues/566233

[^c2]: https://time-machine.readthedocs.io/en/latest/changelog.html#id3
[^c]: https://time-machine.readthedocs.io/en/latest/changelog.html#id5

### Notify maintainers

@fabaff 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/566210
