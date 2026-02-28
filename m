From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yaziPlugins: update on 2026-02-28
Date: Sat, 28 Feb 2026 17:16:59 +0000
Message-ID: <495258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495258
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- chmod: 25.12.29-unstable-2025-12-29 → 26.1.22-unstable-2026-02-27
  Compare: https://github.com/yazi-rs/plugins/compare/517619af126f25f3da096ff156ce46b561b54be3...0897e20d41b79a5ec8e80e645b041bb950547a0b
- drag: 0-unstable-2025-08-29 → 0-unstable-2026-02-21
  Compare: https://github.com/Joao-Queiroga/drag.yazi/compare/27606689cb82c56a19c052a7b7935cd9b1466bab...3dff129c52b30d8c08015e6f4ef8f2c07b299d4b
- git: 25.12.29-unstable-2026-01-26 → 26.1.22-unstable-2026-02-27
  Compare: https://github.com/yazi-rs/plugins/compare/e07bf41442a7f6fdd003069f380e1ae469a86211...0897e20d41b79a5ec8e80e645b041bb950547a0b
- gitui: 0-unstable-2025-05-26 → 0-unstable-2026-02-24
  Compare: https://github.com/gclarkjr5/gitui.yazi/compare/397e9cf9cff536a43e746d72e0e81fd5c3050d2d...b3362f54db9c0da51b1d4fb2fe8315a0dada7274
- mactag: 25.12.29-unstable-2025-12-29 → 26.1.22-unstable-2026-02-27
  Compare: https://github.com/yazi-rs/plugins/compare/517619af126f25f3da096ff156ce46b561b54be3...0897e20d41b79a5ec8e80e645b041bb950547a0b
- mediainfo: 25.5.31-unstable-2026-02-12 → 25.5.31-unstable-2026-02-22
  Compare: https://github.com/boydaihungst/mediainfo.yazi/compare/8ab04b24595e0ba14a815d0596baa6c70986ccc4...20ecff6dd154da4c6e28fc7f754e865fd5f9d1b3
- rsync: 0-unstable-2025-10-23 → 0-unstable-2026-02-28
  Compare: https://github.com/GianniBYoung/rsync.yazi/compare/14d28283f49b39593a2763d7457e0dacb78f7597...c094a5ce2dc2ebdb37f97a6f1f15af6c14c06402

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
GitHub: https://github.com/NixOS/nixpkgs/pull/495258
base-commit: b7ff82388125b3173be50c186c08044f3b415995
