From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] pinocchio: 3.9.0 -> 4.0.0, crocoddyl: 3.2.0 -> 3.2.1, aligator: 0.18.0 -> 0.19.0, mim-solvers: 0.1.1 -> 0.3.0
Date: Fri, 17 Apr 2026 23:40:20 +0000
Message-ID: <511037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511037
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

supersede #509621

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `b88f55f994c93d3e789285b4faec081016aeb0dd`

---
### `x86_64-linux`

  :white_check_mark: 37 packages built:

- aligator
- aligator.doc
- crocoddyl
- crocoddyl.doc
- mim-solvers
- ndcurves
- ndcurves.doc
- pinocchio
- pinocchio.doc
- python313Packages.aligator
- python313Packages.aligator.doc
- python313Packages.crocoddyl
- python313Packages.crocoddyl.doc
- python313Packages.example-robot-data
- python313Packages.example-robot-data.doc
- python313Packages.mim-solvers
- python313Packages.ndcurves
- python313Packages.ndcurves.doc
- python313Packages.pinocchio
- python313Packages.pinocchio.doc
- python313Packages.tsid
- python313Packages.tsid.doc
- python314Packages.aligator
- python314Packages.aligator.doc
- python314Packages.crocoddyl
- python314Packages.crocoddyl.doc
- python314Packages.example-robot-data
- python314Packages.example-robot-data.doc
- python314Packages.mim-solvers
- python314Packages.ndcurves
- python314Packages.ndcurves.doc
- python314Packages.pinocchio
- python314Packages.pinocchio.doc
- python314Packages.tsid
- python314Packages.tsid.doc
- tsid
- tsid.doc

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/511037
base-commit: f7af830dc62b2b435dcae761e29888e89964f4d1
