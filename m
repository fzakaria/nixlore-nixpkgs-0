From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: solfege: cannot open user manual
Date: Sat, 25 Oct 2025 22:42:12 +0000
Message-ID: <455659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455659
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Cannot open user manual by clicking "Help" in the menu and clicking "User manual".

### Steps to reproduce

Open Solfege. Open user manual.

### Expected behaviour

Open user manual.

### Screenshots

_No response_

### Relevant log output

```console
gio: file:///nix/store/4r4l8kn5p4428j03w58wcsnbp2mq8bxb-solfege-3.23.4/share/solfege/help/C/index.html: Error when getting information for file “/nix/store/4r4l8kn5p4428j03w58wcsnbp2mq8bxb-solfege-3.23.4/share/solfege/help/C/index.html”: No such file or directory
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.110, NixOS, 25.05 (Warbler), 25.05.20251010.7e297dd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/7wf5s8skd51jfiym9j6mahxdk6b4ka9b-source`

### Notify maintainers

@bjornfor @orivej @anthonyroussel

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
GitHub: https://github.com/NixOS/nixpkgs/issues/455659
