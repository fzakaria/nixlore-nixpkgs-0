From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yaziPlugins: update on 2026-02-04
Date: Wed, 04 Feb 2026 18:38:28 +0000
Message-ID: <487008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487008
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- mount: 25.12.29-unstable-2026-01-26 → 25.12.29-unstable-2026-01-31
  Compare: https://github.com/yazi-rs/plugins/compare/0c95a0dac882e652f70c6fbc79655658c0cb6e74...d078b01ecbdb0f85f6ea8836a851c6bf72f9f865
- nord: 0-unstable-2025-05-20 → 0-unstable-2026-02-03
  Compare: https://github.com/stepbrobd/nord.yazi/compare/c9a58b4361ac82d5ddc91e6e27b620bb096d0bee...891f0b3048c21ce48cd73948971ebde7a73b7260
- yatline-catppuccin: 0-unstable-2025-03-05 → 0-unstable-2026-02-01
  Compare: https://github.com/imsi32/yatline-catppuccin.yazi/compare/8cc4773ecab8ee8995485d53897e1c46991a7fea...6c3f166231d054bd500585b83280258f3941e3af
- yatline-githead: 0-unstable-2026-01-30 → 0-unstable-2026-01-31
  Compare: https://github.com/imsi32/yatline-githead.yazi/compare/25a068d78838e463a7c34f3674a6f3b986756968...929e52cd6ff9ef0130756260ee5f0af69ce5debe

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
GitHub: https://github.com/NixOS/nixpkgs/pull/487008
base-commit: 07e338b5300a0e1a7f35760f34263c05b339657e
