From: "MindForgeDEV" <MindForgeDEV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: anytype: fails to load interface
Date: Mon, 10 Nov 2025 07:57:48 +0000
Message-ID: <460280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460280
X-GitHub-Login: MindForgeDEV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When starting anytype, the application screen is white (empty) and just the top-bar is visible but mostly does not work

### Steps to reproduce

Install anytype via nixpkgs and run it to see the observed result.

### Expected behaviour

anytype starts normally and displays the window correctly

### Screenshots

https://github.com/user-attachments/assets/fdf17406-886d-4bfc-840d-94323b9db807

### Relevant log output
```console
when running the app via cli, there is only this output:

[Api].exit, relaunch: false
[Api].shutdown, relaunch: false
```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.17.7, NixOS, 25.11 (Xantusia), 25.11.20251108.b6a8526`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/js3h59i67va69xbf90pdvcabd0ddqkcg-source`

### Notify maintainers

Hello to the maintainers { @autrimpo @Adda0 @kira-bruneau } and thank you for your work.

Since i use anytype for my work and business, i am somewhat reliant on it or forced to migrate to logseq or another oss note-taking app if it is not available for longer.

I would be very happy if you would find the time to fix this package, so i can still use my entire second-brain database and don´t have to migrate ^^´.

Thank you in advance and feel free to contact me for more information or help on finding the error at MindForgeDEV@proton.me.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/460280
