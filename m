From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] python3Packages.arviz: 0.23.4 -> 1.1.0
Date: Mon, 02 Mar 2026 23:47:55 +0000
Message-ID: <496016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496016
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- **python3Packages.arviz-base: 0.8.2 -> 1.1.0**
  - Diff: https://github.com/arviz-devs/arviz-base/compare/v0.8.2...v1.1.0
  - Changelog: https://github.com/arviz-devs/arviz-base/blob/v1.1.0/CHANGELOG.md
- **python3Packages.arviz-stats: 0.8.0 -> 1.1.0**
  - Diff: https://github.com/arviz-devs/arviz-stats/compare/v0.8.0...v1.1.0
  - Changelog: https://github.com/arviz-devs/arviz-stats/blob/v1.1.0/CHANGELOG.md
- **python3Packages.arviz-plots: 0.8.0 -> 1.1.0**
  - Diff: https://github.com/arviz-devs/arviz-plots/compare/v0.8.0...v1.1.0
  - Changelog: https://github.com/arviz-devs/arviz-plots/blob/v1.1.0/CHANGELOG.md
- **python3Packages.arviz: 0.23.4 -> 1.1.0**
  - Diff: https://github.com/arviz-devs/arviz/compare/v0.23.4...v1.0.0
  - Changelog: https://github.com/arviz-devs/arviz/blob/v1.0.0/CHANGELOG.md
- **python3Packages.pytensor: 2.38.3 -> 3.0.2**
  - Diff: https://github.com/pymc-devs/pytensor/compare/rel-2.38.3...rel-3.0.2
  - Changelog: https://github.com/pymc-devs/pytensor/releases/tag/rel-3.0.2
- **python3Packages.pymc: 5.28.5 -> 6.0.0**
  - Diff: https://github.com/pymc-devs/pymc/compare/v5.28.5...v6.0.0
  - Changelog: https://github.com/pymc-devs/pymc/releases/tag/v6.0.0

cc @OmnipotentEntity

- Built on platform:
  - [ ] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/496016
base-commit: d9113d4e3181a293b85f2ca7b3ec2917a62f1481
