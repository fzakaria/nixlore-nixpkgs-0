From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yaziPlugins: update on 2026-03-10
Date: Wed, 11 Mar 2026 16:43:12 +0000
Message-ID: <498947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498947
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- mediainfo: 25.5.31-unstable-2026-02-22 → 26.1.22-unstable-2026-03-08
  Compare: https://github.com/boydaihungst/mediainfo.yazi/compare/20ecff6dd154da4c6e28fc7f754e865fd5f9d1b3...6fbed8d3b34e2f72a52a481ea1461db112ea835d
- ouch: 0-unstable-2026-01-09 → 0-unstable-2026-03-03
  Compare: https://github.com/ndtoan96/ouch.yazi/compare/594b8a2b246633d46b03a3261c9aebd1c4b5abf3...406ce6c13ec3a18d4872b8f64b62f4a530759b2c
- rsync: 0-unstable-2026-02-28 → 0-unstable-2026-03-07
  Compare: https://github.com/GianniBYoung/rsync.yazi/compare/c094a5ce2dc2ebdb37f97a6f1f15af6c14c06402...44f6979e5739c04039b1a8b0a04b2e2cb6cde46c

## Things done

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
GitHub: https://github.com/NixOS/nixpkgs/pull/498947
base-commit: 22dbe0aa5945c97d9863521a402a798033a52612
