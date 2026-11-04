From: "vassilit" <vassilit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_rmlint_2.10.2_=E2=86=92_2.11.0?=
Date: Wed, 04 Nov 2026 21:16:50 +0000
Message-ID: <583321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583321
X-GitHub-Login: vassilit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Package name

rmlint

### Upstream version

2.11.0

### Nixpkgs version

2.10.2

### Changelog

https://github.com/sahib/rmlint/blob/develop/CHANGELOG.md

### Additional context

2.10.2 was released on 2023-08-08
2.11.0 was released on 2026-11-01

The _nixpkgs-update_ tool didn't seem to have catched 2.10.3 in 2025 and 2.10.4 (plus 2.11.0-rc.0).

Note that `--prefix` is now `PREFIX=` and `DESTDIR=` is supported for staging.

I am an upstream maintainer of rmlint and don't hesitate to give feedback for us to adapt the building script to be painless for packagers.


### Notify maintainers

Maintainers:
@aaschmid
@k0ral

Have expressed interested in the past:
@reedriley
@SandaruKasa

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
GitHub: https://github.com/NixOS/nixpkgs/issues/583321
