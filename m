From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yaziPlugins: update on 2026-03-19
Date: Fri, 20 Mar 2026 13:01:33 +0000
Message-ID: <501626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501626
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- compress: 25.12.29-unstable-2026-01-24 → 25.12.29-unstable-2026-03-15
  Compare: https://github.com/KKV9/compress.yazi/compare/cb6e8ec0141915dc319ccd6b904dcd2f03502576...46a6b9f02ff2f8aced466a1f01a3fe241f1cd45f
- lazygit: 0-unstable-2025-12-31 → 0-unstable-2026-03-12
  Compare: https://github.com/Lil-Dank/lazygit.yazi/compare/0e56060192d1ccd307664bf93b3d0beb1efe528e...8c4086c813c5856ab9571ae9142ed7d40ed3211e
- mediainfo: 26.1.22-unstable-2026-03-08 → 26.1.22-unstable-2026-03-17
  Compare: https://github.com/boydaihungst/mediainfo.yazi/compare/6fbed8d3b34e2f72a52a481ea1461db112ea835d...26a75daabe768347d45aa65be4c75cfb15772ef2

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
GitHub: https://github.com/NixOS/nixpkgs/pull/501626
base-commit: c7673e9a9a58dde446a5fe1d089d6cc12aa41238
