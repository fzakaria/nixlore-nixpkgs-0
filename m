From: "buhtz" <buhtz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: backintime*: Missing NixOS maintainer contact
Date: Sun, 14 Jun 2026 06:39:09 +0000
Message-ID: <531574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531574
X-GitHub-Login: buhtz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Hi,
upstream maintainer of backintime here.

Your install script of backintime-qt and backintime-common lack of contact information. It would ease several things if I had a contact person on your side.

I do have a user experiencing some problems related to NixOS-packaging. He also offers some workarounds. Please have a look.

https://github.com/bit-team/backintime/issues/2516

Maybe you can improve your packaging.
But I am also open for suggestions to implement assisting solutions at upstream.

Best,
Christian Buhtz

### Steps to reproduce

Read
https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ba/backintime-common/package.nix
or
https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ba/backintime-qt/package.nix

And see there is no contact info.

### Expected behaviour

Comments in the nix file offering a name and contact (email, mailinglist, ...).

I am aware of the https://search.nixos.org/packages but don't understand where it get its meta data from.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

I don't use NixOS

### Notify maintainers

@stephen-huan

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/531574
