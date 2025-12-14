From: "RJGhugo" <RJGhugo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnome Evolution - IPv6 only
Date: Sun, 14 Dec 2025 10:13:43 +0000
Message-ID: <470681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470681
X-GitHub-Login: RJGhugo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

"Gnome Evolution" can not connect to the E-Mail-Server with IPv6 only network.

### Steps to reproduce

Restart "Gnome Evolution"

### Expected behaviour

Connect to the E-Mail-Server

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

IPv6 only: **no** connection
dual stack: working

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.12.61, NixOS, 25.11 (Xantusia), 25.11.20251209.09eb77e`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.31.2`
- channels(root): `"nixos-25.11"`
- nixpkgs: `/nix/store/wdqrnd6fkxdsf4xn2kkfa8f42shfw0i3-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/470681
