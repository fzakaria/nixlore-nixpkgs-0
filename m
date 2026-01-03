From: "mushrowan" <mushrowan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] modules/git: adopt
Date: Sat, 03 Jan 2026 20:44:27 +0000
Message-ID: <476697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476697
X-GitHub-Login: mushrowan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For module `programs.git`:

* add myself to maintainers ([[Tracking] figsoda removed as maintainer -- adopt their packages! #458096](https://github.com/NixOS/nixpkgs/issues/458096));

## Things done

* Built on platform:

  * [ ]  x86_64-linux
  * [ ]  aarch64-linux
  * [ ]  x86_64-darwin
  * [ ]  aarch64-darwin

* Tested, as applicable:

  * [ ]  [NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) in [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests).
  * [ ]  [Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) at `passthru.tests`.
  * [ ]  Tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test) for functions and "core" functionality.

* [ ]  Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage).

* [ ]  Tested basic functionality of all binary files, usually in `./result/bin/`.

* Nixpkgs Release Notes

  * [ ]  Package update: when the change is major or breaking.

* NixOS Release Notes

  * [ ]  Module addition: when adding a new NixOS module.
  * [ ]  Module update: when the change is significant.

* [x]  Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.

Add a 👍 [reaction](https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/) to [pull requests you find important](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/476697
base-commit: 8b74be2fd76533f4405d4d914c3d92fb2dcc84c4
