From: "Jysve" <Jysve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] jetbrains: 2025.2.3 -> 2025.3.0.4
Date: Sat, 13 Dec 2025 08:17:59 +0000
Message-ID: <470379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470379
X-GitHub-Login: Jysve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
jetbrains.plugins: update
```
```
jetbrains: 2025.2.3 -> 2025.3.0.4

jetbrains.clion: 2025.2.4 -> 2025.3
jetbrains.datagrip: 2025.2.4 -> 2025.3
jetbrains.dataspell: 2025.2.3 -> 2025.3
jetbrains.gateway: 2025.2.4 -> 2025.3
jetbrains.goland: 2025.2.4 -> 2025.3
jetbrains.idea-ultimate: 2025.2.4 -> 2025.3
jetbrains.phpstorm: 2025.2.4 -> 2025.3
jetbrains.pycharm-professional: 2025.2.4 -> 2025.3
jetbrains.rider: 2025.3 -> 2025.3.0.4
jetbrains.ruby-mine: 2025.2.4 -> 2025.3
jetbrains.rust-rover: 2025.2.4.1 -> 2025.3
jetbrains.webstorm: 2025.2.4 -> 2025.3
```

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/470379
base-commit: 60f1ca3a5d749efee7ff2258230cb0175b7aa2d8
