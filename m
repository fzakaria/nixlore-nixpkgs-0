From: "MarvinJWendt" <MarvinJWendt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nodejs_25: darwin build error
Date: Wed, 17 Dec 2025 09:22:52 +0000
Message-ID: <471602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471602
X-GitHub-Login: MarvinJWendt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Installing `nodePackages_latest.nodejs` results in a build error on my macOS machine. The same flake builds on my NixOS machines.

### Steps to reproduce

Installing `nodePackages_latest.nodejs` via flake.

### Expected behaviour

No build error.

### Screenshots

_No response_

### Relevant log output

[log.txt](https://github.com/user-attachments/files/24209149/log.txt) (too long for GitHub)

### Additional context


### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/k8g706a64pd81qz6zvqlmq7yd4j0pca7-source`



### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@aduh95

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
GitHub: https://github.com/NixOS/nixpkgs/issues/471602
