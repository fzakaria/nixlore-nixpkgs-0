From: "ldare373" <ldare373@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_immich_1.138.1_=E2=86=92_1.140.1?=
Date: Sat, 23 Aug 2025 04:37:33 +0000
Message-ID: <436076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436076
X-GitHub-Login: ldare373
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Package name

immich

### Upstream version

~~1.139.2~~
1.140.0

### Nixpkgs version

1.138.1

### Changelog

~~https://github.com/immich-app/immich/releases/tag/v1.139.2~~
https://github.com/immich-app/immich/releases/tag/v1.140.0

### Additional context

Looks like the [move from `npm` to `pnpm`](https://github.com/immich-app/immich/commit/845b0f2073437992e16dba25420d40e2e53941a0#diff-139617765b1e6e524ac53308ebacd758a4cef34c596b47f4ac3688652fd49518) removed the lockfiles used by this package, complicating things.

### Notify maintainers

@dotlambda @jvanbruegge @Scrumplex @Titaniumtown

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
GitHub: https://github.com/NixOS/nixpkgs/issues/436076
