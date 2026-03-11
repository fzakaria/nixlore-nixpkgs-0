From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] imagemagick: 7.1.2-15 -> 7.1.2-16
Date: Wed, 11 Mar 2026 17:05:07 +0000
Message-ID: <498956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498956
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ImageMagick/ImageMagick/compare/7.1.2-15...7.1.2-16

Changelog: https://github.com/ImageMagick/Website/blob/main/ChangeLog.md

fixes https://github.com/NixOS/nixpkgs/issues/498842
fixes https://github.com/NixOS/nixpkgs/issues/498843
fixes https://github.com/NixOS/nixpkgs/issues/498846
fixes https://github.com/NixOS/nixpkgs/issues/498850
fixes https://github.com/NixOS/nixpkgs/issues/498825
fixes https://github.com/NixOS/nixpkgs/issues/498831
fixes https://github.com/NixOS/nixpkgs/issues/498838
fixes https://github.com/NixOS/nixpkgs/issues/498844
fixes https://github.com/NixOS/nixpkgs/issues/498826
fixes https://github.com/NixOS/nixpkgs/issues/498827
fixes https://github.com/NixOS/nixpkgs/issues/498836
fixes https://github.com/NixOS/nixpkgs/issues/498834
fixes https://github.com/NixOS/nixpkgs/issues/498824
fixes https://github.com/NixOS/nixpkgs/issues/498823
fixes https://github.com/NixOS/nixpkgs/issues/498832
fixes https://github.com/NixOS/nixpkgs/issues/498835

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
GitHub: https://github.com/NixOS/nixpkgs/pull/498956
base-commit: 84e67fe3ff80b00b2ef6bf52fe2ff51efd6eae46
