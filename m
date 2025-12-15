From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] python3Packages.coffea: 2025.11.0 -> 2026.9.0
Date: Mon, 15 Dec 2025 21:18:44 +0000
Message-ID: <471154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471154
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- **python3Packages.loky: init at 3.5.6**
- **python3Packages.vector: remove unused and broken dask-awkward test dependency**
- **python3Packages.coffea: 2025.11.0 -> 2026.9.0** ([Diff](https://github.com/CoffeaTeam/coffea/compare/v2025.11.0...v2026.9.0), [Changelog](https://github.com/CoffeaTeam/coffea/releases/tag/v2026.9.0))
- **fastjet: 3.4.3 -> 3.5.1** ([Diff](https://gitlab.com/fastjet/fastjet/-/compare/fastjet-3.4.3...fastjet-3.5.1), [Changelog](https://gitlab.com/fastjet/fastjet/-/blob/fastjet-3.5.1/NEWS))
- **python3Packages.fastjet: 3.5.1.2 -> 3.5.1.4** ([Diff](https://github.com/scikit-hep/fastjet/compare/v3.5.1.2...v3.5.1.4), [Changelog](https://github.com/scikit-hep/fastjet/releases/tag/v3.5.1.4))

cc @veprbl

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/471154
base-commit: afb66c0bdb9b2d0acf62baef2bfac66166983e22
