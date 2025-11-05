From: "DUOLabs333" <DUOLabs333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glib: glib-2.0.pc isn't provided
Date: Wed, 05 Nov 2025 20:22:57 +0000
Message-ID: <458929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458929
X-GitHub-Login: DUOLabs333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Installing the "glib" package does not provide "glib-2.0.pc"

### Steps to reproduce

1. Install "glib"
2. Search using `fd glib-2.0.pc /nix`
3. See that no results show up.

### Expected behaviour

glib-2.0.pc being available

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

warning: unknown experimental feature 'repl-flake'
 - system: `"aarch64-darwin"`
 - host os: `Darwin 20.6.0, macOS 11.7.10`
 - multi-user?: `yes`
 - sandbox: `no`
warning: unknown experimental feature 'repl-flake'
 - version: `nix-env (Nix) 2.31.0`
 - nixpkgs: `/nix/store/gbcxxnc5wkgsgiccx7s8xwfiqvrblf4w-source`

### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/458929
