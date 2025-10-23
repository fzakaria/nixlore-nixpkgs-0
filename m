From: "tnikkel" <tnikkel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox: crashes at nsPNGEncoder::ConvertHostARGBRow
Date: Thu, 23 Oct 2025 00:57:00 +0000
Message-ID: <454734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454734
X-GitHub-Login: tnikkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Hi, I work on the Firefox project and are crash tracker has collecting many crashes that seem to be only happening on macos in the nix version of Firefox. We have a bug filed at https://bugzilla.mozilla.org/show_bug.cgi?id=1995582 with more info. I'm filing this issue to get in contact with the nix project to try to understand what is happening.

### Steps to reproduce

We don't have steps, just crashes reported using our crash reporting infrastructure.

### Expected behaviour

No crashes

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

Sorry I'm not a nix user experiencing this problem so I can't provide this.

### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/454734
