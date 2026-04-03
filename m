From: "XDuskAshes" <XDuskAshes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenAsar (maybe Vencord): GIFs don't play
Date: Fri, 03 Apr 2026 21:33:14 +0000
Message-ID: <506411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506411
X-GitHub-Login: XDuskAshes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

GIFs do not play on Discord with OpenAsar override applied. Just the first frame shows and nothing else.

### Steps to reproduce

1. Install Discord with OpenAsar override.
2. Send a GIF or attempt to view a GIF.
3. See the GIF does not play.

### Expected behaviour

GIFs show at least two frames of animation.

### Screenshots

No screenshots and unsure if videos here are allowed. 🤷 

### Relevant log output

```console
N/A
```

### Additional context

This could be a Vencord + OpenAsar interaction but I am unsure and have not been able to produce such a thing in my testing, however anyone who finds different is obviously welcome to share.

### System metadata

```-  
 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.9-zen1, NixOS, 26.05 (Yarara), 26.05.20260401.6201e20`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/xaknai40sz4yyy5658prwrwmfycj4xvm-source`
```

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
GitHub: https://github.com/NixOS/nixpkgs/issues/506411
