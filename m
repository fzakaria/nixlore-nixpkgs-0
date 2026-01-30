From: "no-ej" <no-ej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnucash: Documentation doesn't work
Date: Fri, 30 Jan 2026 14:38:36 +0000
Message-ID: <485355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485355
X-GitHub-Login: no-ej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Launching `Contents` or the `Tutorial and Concepts Guide` from the `Help` menu returns the following error message

> GnuCash could not find the files of the help documentation.
> This is likely because the "gnucash-docs" package is not properly installed.

There is no `gnucash-docs` package in the repo.

### Steps to reproduce

Launc `Contents` or the `Tutorial and Concepts Guide` from the `Help` menu

### Expected behaviour

Documentation should open

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.67, NixOS, 25.11 (Xantusia), 25.11.4882.fa83fd837f30`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11, nixos-unstable"`
 - nixpkgs: `/nix/store/92whgkr8m3fgxwkymhxkwf134kvk53ca-nixos-25.11/nixos`

### Notify maintainers

@nevivurn @ryand56

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/485355
