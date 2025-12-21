From: "duwenba" <duwenba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wpsoffice-cn: unable to login
Date: Sun, 21 Dec 2025 09:04:17 +0000
Message-ID: <472915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472915
X-GitHub-Login: duwenba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

无法登陆，（似乎是无法使用联网功能，ai页面同样加载不出来，其他页面需要登陆的也用不了）

### Steps to reproduce

1. 从 unstable 频道安装 wpsoffice-cn
2. 启动wpsoffice-cn
3. 点击右上角登陆
4. 弹窗一直处于加载状态

### Expected behaviour

登陆窗口无法加载

### Screenshots

https://github.com/user-attachments/assets/d7b5f465-5067-499b-8e1c-22c743409b80

https://github.com/user-attachments/assets/0af1e397-6ffe-4743-a5a6-566a8e5f40bf

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.62, NixOS, 26.05 (Yarara), 26.05.20251218.c6245e8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `"home-manager, nixos-25.05"`
 - nixpkgs: `/nix/store/24b29jfv23y9mh5ib7a5yljcgm0n65kw-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/472915
