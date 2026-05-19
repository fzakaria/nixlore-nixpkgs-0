From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yaziPlugins: update on 2026-05-20
Date: Tue, 19 May 2026 15:28:28 +0000
Message-ID: <521976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521976
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- bypass: 0-unstable-2025-06-01 → 0-unstable-2026-05-17
  Compare: https://github.com/Rolv-Apneseth/bypass.yazi/compare/c1e5fcf6eeed0bfceb57b9738da6db9d0fb8af56...4a0c70ec9122d884deb659ff620af0098314c136
- clipboard: 0-unstable-2026-05-10 → 0-unstable-2026-05-20
  Compare: https://github.com/XYenon/clipboard.yazi/compare/68b506d9a9c2c5dde01a078a589520f551d05fe5...a125df07ba69c893df0e22592e55c1130ce16fe4
- full-border: 0-unstable-2026-04-22 → 0-unstable-2026-05-13
  Compare: https://github.com/yazi-rs/plugins/compare/034efd687f689f1981ab0e5a7dd46c1e1b4a08c9...5d5c4803dd12bab4e4f19d606f8db0c871e6bec5
- git: 0-unstable-2026-02-27 → 0-unstable-2026-05-09
  Compare: https://github.com/yazi-rs/plugins/compare/0897e20d41b79a5ec8e80e645b041bb950547a0b...1db18bb5a1c962f95873654a7af1202abb98da60
- mediainfo: 0-unstable-2026-04-10 → 0-unstable-2026-05-19
  Compare: https://github.com/boydaihungst/mediainfo.yazi/compare/49f5ab722d617a64b3bea87944e3e4e17ba3a46b...4f80288c7286efb7ea3ffb6193027f2f1a027473
- mount: 0-unstable-2026-04-09 → 0-unstable-2026-05-09
  Compare: https://github.com/yazi-rs/plugins/compare/7749958b00d461d3c0fba4aa651940d778d1fc3f...16e8ed382db5fc5ea9d179a2803d86859803fae0
- split-tabs: 0-unstable-2026-05-13 → 0-unstable-2026-05-17
  Compare: https://github.com/terrakok/split-tabs.yazi/compare/6da6089a0943bf5b9ee18942a890c294d4f227bc...da25bc0c02f669ef5d939bb03597f4ae557834ec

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
- [ ] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/521976
base-commit: 22dcc7e4821c231607aacd682b035f29fabc2f8f
