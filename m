From: "clot27" <clot27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ly: v1.1.x fails to launch with error `etc/ly/setup.sh doesn't exist`
Date: Sat, 30 Aug 2025 17:34:33 +0000
Message-ID: <438679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438679
X-GitHub-Login: clot27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Even after entering the correct password, it blinks back to login screen, here's a screen recording of whats happening

https://github.com/user-attachments/assets/245298dd-cb95-4867-a65a-99bcfd6af7dd

### Steps to reproduce

Install ly and try to login

### Expected behaviour

Should be able to login successfuly

### Screenshots

https://github.com/user-attachments/assets/caba17cb-2054-4dfd-af65-3ef42567519b

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

- system: "x86_64-linux"
- host os: `Linux 6.12.43, NixOS, 25.05 (Warbler); 25.05.20250826.4e7667a`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.28.4`
- nixpkgs: `/nix/store/7swmjsxz9m2gamk8q5m0m2byb2gq35v5-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/438679
