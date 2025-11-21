From: "elijahimmer" <elijahimmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_tailscale_1.90.6_=E2=86=92_1.90.8?=
Date: Fri, 21 Nov 2025 18:47:22 +0000
Message-ID: <463830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463830
X-GitHub-Login: elijahimmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Package name

tailscale

### Upstream version

1.90.8

### Nixpkgs version

unstable

### Changelog

https://tailscale.com/changelog

### Additional context

From the Tailscale dashboard and security bulletin, there is a known security vulnerability on linux with tailscale lock named TS-2025-008.
https://tailscale.com/security-bulletins#ts-2025-008

They suggest upgrading to `1.90.8` (the most recent update at time of writing). The current version is `1.90.6` on unstable and `1.82.5` on stable.

### Notify maintainers

@martinbaillie @06kellyjac @mfrw @philiptaron @pyrox0 @ryan4yin
(not sure who of you to ping, so sorry for the mass ping)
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
GitHub: https://github.com/NixOS/nixpkgs/issues/463830
