From: "djmaze" <djmaze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?nvidia-x11:_CVE=E2=80=912025=E2=80=9123277_/_CVE=E2=80=912025?= =?utf-8?q?=E2=80=9123278_/_CVE=E2=80=912025=E2=80=9123279_/_CVE=E2=80=912?= =?utf-8?q?025=E2=80=9123286?=
Date: Tue, 29 Jul 2025 06:21:11 +0000
Message-ID: <429277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429277
X-GitHub-Login: djmaze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

linuxPackages.nvidiaPackages.production still is 570.153.02 on 25.05, which is vulnerable to several high severity CVEs. See [NVidia's announcement](https://nvidia.custhelp.com/app/answers/detail/a_id/5670).

### Steps to reproduce

-

### Expected behaviour

no CVE

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

25.05

### Notify maintainers

@Kiskae @edwtjo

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
GitHub: https://github.com/NixOS/nixpkgs/issues/429277
