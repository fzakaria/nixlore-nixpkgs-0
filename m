From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] fittrackee: 0.11.2 -> 1.3.3
Date: Sat, 20 Sep 2025 15:37:19 +0000
Message-ID: <444673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444673
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/SamR1/FitTrackee/releases/tag/v0.12.0
changelog: https://github.com/SamR1/FitTrackee/releases/tag/v0.12.1
changelog: https://github.com/SamR1/FitTrackee/releases/tag/v0.12.2
changelog: https://github.com/SamR1/FitTrackee/releases/tag/v1.0.0
...
changelog: https://github.com/SamR1/FitTrackee/releases/tag/v1.1.2
...
changelog: https://codeberg.org/FitTrackee/FitTrackee/releases/tag/v1.2.2
changelog: https://codeberg.org/FitTrackee/FitTrackee/releases/tag/v1.3.0
changelog: https://codeberg.org/FitTrackee/FitTrackee/releases/tag/v1.3.1
changelog: https://codeberg.org/FitTrackee/FitTrackee/releases/tag/v1.3.2
changelog: https://codeberg.org/FitTrackee/FitTrackee/releases/tag/v1.3.3

Updated python3Packages.flask-dramatiq and python3Packages.periodiq to handle dramatiq 2.0 upgrade.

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
  - [x] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/444673
base-commit: 8f83830be154588e56a7f2ecc2219419c46866c1
