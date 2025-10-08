From: "robwithhair" <robwithhair@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_emacsPackages.org-jira_20250802.302_=E2=86=92_2?= =?utf-8?q?0251004.1853?=
Date: Wed, 08 Oct 2025 12:44:23 +0000
Message-ID: <449908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449908
X-GitHub-Login: robwithhair
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Package name

emacsPackages.org-jira

### Upstream version

20251004.1853

### Nixpkgs version

20250802.302

### Changelog

_No response_

### Additional context

Latest version is available via Melpa - https://melpa.org/#/org-jira

However when installed via nix packages unstable as follows the older version is installed:
```
  emacsWithPackages (with epkgs.melpaPackages; [                                                                                                                                                 
   ...                                                                                                  
    org-jira                                                                                                                                                                      
  ])   
```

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
GitHub: https://github.com/NixOS/nixpkgs/issues/449908
