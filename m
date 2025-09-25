From: "tensor5" <tensor5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?supabase-cli:_don=E2=80=99t_use_pre-release_versions?=
Date: Thu, 25 Sep 2025 08:53:32 +0000
Message-ID: <445981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445981
X-GitHub-Login: tensor5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

The auto-update script uses pre-release versions, currently [2.45.2](https://github.com/supabase/cli/releases/tag/v2.45.2).

### Steps to reproduce

https://github.com/NixOS/nixpkgs/blob/e2642aa7d5a15eae586932a56f4294934f959c14/pkgs/by-name/su/supabase-cli/package.nix#L13

### Expected behaviour

Should use pre-release versions only.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

not relevant

### Notify maintainers

@Gerschtli 
@kashw2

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
GitHub: https://github.com/NixOS/nixpkgs/issues/445981
