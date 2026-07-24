From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_bisq1_v1.10.3_=E2=86=92_v1.10.4?=
Date: Fri, 24 Jul 2026 22:56:08 +0000
Message-ID: <545425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545425
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Package name

bisq1

### Upstream version

1.10.4

### Nixpkgs version

1.10.3

### Changelog

https://github.com/bisq-network/bisq/releases/tag/v1.10.4

### Additional context

On occasion, the Bisq network updates the required minimum version of the Bisq client. This is the case for  the 1.10.4 update. Meaning, users with clients older than 1.10.4 will not be able to trade.

"This is an important security update that fixes vulnerabilities identified during our recent security audit.
Updating to this version is required to continue trading. "

See https://github.com/bisq-network/bisq/releases/tag/v1.10.4

Since Bisq1 was reintroduced to Nixpkgs after NixOS 26.05, -- thanks you @philipmw  -- there's no need for a backport.

### Notify maintainers

@philipmw 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/545425
