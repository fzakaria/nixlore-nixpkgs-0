From: "XDuskAshes" <XDuskAshes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenAsar: Does not play GIFs or videos
Date: Mon, 06 Apr 2026 10:31:22 +0000
Message-ID: <507233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507233
X-GitHub-Login: XDuskAshes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Similar to #506411, although I closed it to make this issue in hopes this gets fixed.

GIFs and videos do not play. Both just show the first frame and videos do not play audio. The GIF picker also does not display many of the GIFs.

### Steps to reproduce

1. Install Discord with OpenAsar. That is determined to be the issue.

### Expected behaviour

GIFs and videos play more than one frame.

### Screenshots

N/A

### Relevant log output

```console
N/A
```

### Additional context

Note again that this is a better version of #506411 made in the hopes this gets fixed.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.9-zen1, NixOS, 26.05 (Yarara), 26.05.20260401.6201e20`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/xaknai40sz4yyy5658prwrwmfycj4xvm-source`

### Notify maintainers

@Scrumplex 
@jopejoe1 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/507233
