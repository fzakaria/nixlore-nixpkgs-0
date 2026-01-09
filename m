From: "Crocmagnon" <Crocmagnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Module Request: nixos/unpackerr
Date: Fri, 09 Jan 2026 19:55:50 +0000
Message-ID: <478499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478499
X-GitHub-Login: Crocmagnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the proposed module

Setup unpackerr as a systemd service so that it can run alongside the [`servarr`](https://github.com/NixOS/nixpkgs/tree/nixos-25.11/nixos/modules/services/misc/servarr) stack (radarr, prowlarr, sonarr, ...)

### Additional context

There is an old open PR: https://github.com/NixOS/nixpkgs/pull/241605 ; maybe this could be revived?
I'm ticking the checkbox below given the age of the PR.

### Notify maintainers

`unpackerr` has no maintainers.
Pinging @purcell @nyanloutre who are mentioned on at least two other packages of the servarr stack.
Sorry in advance for the noise ; let me know if you would prefer not being tagged here.

Pinging @paulbrien who is the author of the existing PR.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this module does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+module+%28new%29%22) or in [NixOS Unstable](https://search.nixos.org/options?channel=unstable).
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+module+%28new%29%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/478499
