From: "vic-bart" <vic-bart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_CloudCompare_2.13.2_=E2=86=92_master?=
Date: Mon, 17 Aug 2026 01:09:01 +0000
Message-ID: <553490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553490
X-GitHub-Login: vic-bart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Package name

CloudCompare

### Upstream version

master

### Nixpkgs version

2.13.2

### Changelog

_No response_

### Additional context

CloudCompare has not had a new official release for 2 years, despite having (at time of writing) 388 new commits to master, compared to the 39 commits between v2.13.2 and v2.13.1, or the 357 commits between v2.13.2 and v2.12.4.

Would it be possible to have the CloudCompare derivation pinned against one of the later stable commits on master, or does nixpkgs have a rule to only use official releases? 

(FYI CloudCompare currently fails to derive on unstable; the fix was added to CloudCompare 4 months ago. Rather than patching that fix, why do we not update the version to something that is not 2 years old?) 

### Notify maintainers

@nh2 @imincik @autra @l0b0 @nialov @sikmir @willcohen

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
GitHub: https://github.com/NixOS/nixpkgs/issues/553490
