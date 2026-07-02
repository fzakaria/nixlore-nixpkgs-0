From: "frozen-cdn" <frozen-cdn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update Request: tor-browser aarch64
Date: Thu, 02 Jul 2026 20:19:16 +0000
Message-ID: <537927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537927
X-GitHub-Login: frozen-cdn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Package name

tor-browser

### Upstream version

latest

### Nixpkgs version

doesn't exist

### Changelog

_No response_

### Additional context

Hello!  Novice user, tor-browser STILL hasn't been fixed for aarch64 after months of waiting!
I tried downloading the .tar.gz from tor directly since NixOS doesn't seem to ever update it, and then it says

./start-tor-browser: line 295: file: command not found
./start-tor-browser: line 297: [: 64: unary operator expected
Could not start dynamically linked executable: ./firefox.real
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld

NixOS is the only Linux I've tried that has no tor-browser, please assist, thanks!

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/537927
