From: "nagyv" <nagyv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: antigravity: Package is damaged on MacOS
Date: Fri, 23 Jan 2026 21:04:07 +0000
Message-ID: <483180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483180
X-GitHub-Login: nagyv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

https://github.com/user-attachments/assets/183ab4d0-e611-4a3c-a937-e21fe942b522

I tested it both on 25.11 and unstable channel (commit: [88d3861a](https://github.com/NixOS/nixpkgs/tree/88d3861acdd3d2f0e361767018218e51810df8a1) )

### Steps to reproduce

Installed with nix-darwin, both the 25.11 and the unstable channel show the same error.

### Expected behaviour

Antigravity launches

### Screenshots

See above

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/i5b6sg1gwydnq62rp47argvyvn7889j2-source`

### Notify maintainers

@xiaoxiangmoe @Zaczero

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
GitHub: https://github.com/NixOS/nixpkgs/issues/483180
