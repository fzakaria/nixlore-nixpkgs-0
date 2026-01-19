From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.beartype: 0.21.0 -> 0.22.9
Date: Mon, 19 Jan 2026 17:28:33 +0000
Message-ID: <481705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481705
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/beartype/beartype/compare/v0.21.0...v0.22.9

Changelog:
https://github.com/beartype/beartype/releases/tag/v0.22.0
           https://github.com/beartype/beartype/releases/tag/v0.22.1
           https://github.com/beartype/beartype/releases/tag/v0.22.2
           https://github.com/beartype/beartype/releases/tag/v0.22.3
           https://github.com/beartype/beartype/releases/tag/v0.22.4
           https://github.com/beartype/beartype/releases/tag/v0.22.5
           https://github.com/beartype/beartype/releases/tag/v0.22.6
           https://github.com/beartype/beartype/releases/tag/v0.22.7
           https://github.com/beartype/beartype/releases/tag/v0.22.8
           https://github.com/beartype/beartype/releases/tag/v0.22.9

closes https://github.com/NixOS/nixpkgs/pull/450633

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
GitHub: https://github.com/NixOS/nixpkgs/pull/481705
base-commit: b2e2a78d975df59b1a5ee1ffd2a08cf42be7845c
