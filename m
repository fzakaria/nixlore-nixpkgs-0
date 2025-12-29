From: "louwers" <louwers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: epiphany: wrong font on startup page
Date: Mon, 29 Dec 2025 19:31:47 +0000
Message-ID: <475132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475132
X-GitHub-Login: louwers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

It looks like epiphany shows the wrong front on startup.

It may be related to the fact that I also have KDE installed?

### Steps to reproduce

1. Install epiphany
2. Open epiphany

### Expected behaviour

Show a sans-serif font

### Screenshots

https://github.com/user-attachments/assets/76950190-88cd-48b8-a9a2-f54ff317245e

https://github.com/user-attachments/assets/dd6167f7-e0cc-459d-beae-35c42a527748

### Relevant log output
```console
No log output
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 25.11 (Xantusia), 25.11.2403.76701a179d3a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11, nixos-unstable"`
 - nixpkgs: `/nix/store/1lvfcfvk3mz6pmrh63ljhfz7v9hw1aca-nixos-25.11/nixos`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/475132
