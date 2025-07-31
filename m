From: "derethil" <derethil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stremio: not available on the darwin platform
Date: Thu, 31 Jul 2025 02:54:49 +0000
Message-ID: <429737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429737
X-GitHub-Login: derethil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The Stremio package does not support the darwin platform despite being available for MacOS.

### Steps to reproduce

1. Attempt to use Stremio on darwin
2. Observe that package is not available

### Expected behaviour

Stremio should be supported on darwin. 

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"aarch64-darwin"`
- host os: `Darwin 24.6.0, macOS 15.6`
- multi-user?: `yes`
- sandbox: `no`
- version: `nix-env (Nix) 2.30.2`
- channels(root): `"nixpkgs"`
- nixpkgs: `/nix/store/0v5sazwn75a33dkbqmvykmkfb5nw87b9-nixpkgs/nixpkgs`

### Notify maintainers

@abbradar @griffi-gh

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
GitHub: https://github.com/NixOS/nixpkgs/issues/429737
