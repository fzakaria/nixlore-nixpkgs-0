From: "jamesward" <jamesward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jetbrains: 2025.2.1 -> 2025.3.2
Date: Mon, 08 Dec 2025 16:03:18 +0000
Message-ID: <469024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469024
X-GitHub-Login: jamesward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

    jetbrains: 2025.2.1 -> 2025.3.2
    
    jetbrains.clion: 2025.2.5 -> 2025.3.1
    jetbrains.datagrip: 2025.3 -> 2025.3.2
    jetbrains.dataspell: 2025.2.3 -> 2025.3.1
    jetbrains.gateway: 2025.2.5 -> 2025.3
    jetbrains.goland: 2025.2.5 -> 2025.3
    jetbrains.idea: 2025.2.5 -> 2025.3.1
    jetbrains.mps: 2025.2.1 -> 2025.3
    jetbrains.phpstorm: 2025.2.5 -> 2025.3.1
    jetbrains.pycharm: 2025.2.5 -> 2025.3.1
    jetbrains.rider: 2025.3.0.3 -> 2025.3.1
    jetbrains.ruby-mine: 2025.2.5 -> 2025.3.1
    jetbrains.rust-rover: 2025.2.5 -> 2025.3.1
    jetbrains.webstorm: 2025.2.5 -> 2025.3.1

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/469024
base-commit: 4ebb874181e7f01928c546954fb197b87e2c00d0
