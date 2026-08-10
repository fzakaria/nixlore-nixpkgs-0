From: "clayt0nk" <clayt0nk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_joplin-desktop_3.6.15_=E2=86=92_3.7.0+?=
Date: Mon, 10 Aug 2026 07:56:02 +0000
Message-ID: <551039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551039
X-GitHub-Login: clayt0nk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Package name

joplin-desktop

### Upstream version

3.7

### Nixpkgs version

3.6.15

### Changelog

_No response_

### Additional context

All 3.7 versions in github are marked pre-release, but it appears that 3.7 has been released to at least FDroid, some time ago already. As a result, the server-side database is no longer compatible with pre-3.7 versions of joplin, ie. both stable and unstable versions in NixOS. It would be nice (would fix my problem) if the unstable version could be bumped to 3.7, as my desktop-joplin has been unrendered unable to sync.

The error message in desktop-joplin is

> In order to synchronise, please upgrade your application to version 3.7.0+

### Notify maintainers

@fugidev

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
GitHub: https://github.com/NixOS/nixpkgs/issues/551039
