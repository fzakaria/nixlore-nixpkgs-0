From: "woodworker" <woodworker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aws-vault: abandoned project used for package
Date: Wed, 22 Oct 2025 12:05:10 +0000
Message-ID: <454530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454530
X-GitHub-Login: woodworker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The currently used repo for aws-vault is abandoned since years. see https://github.com/99designs/aws-vault/issues/1269

There is a maintained fork: https://github.com/ByteNess/aws-vault
So maybe switch the package to this fork

i wasn't sure if this is "just" a version bump ticket but since it is changing the repo i thought its more of a bug since it is not maintained anymore

### Steps to reproduce

install aws-vault - its the same old version since year

### Expected behaviour

i get a current version of aws-vault

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

not needed in this case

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
GitHub: https://github.com/NixOS/nixpkgs/issues/454530
