From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yaziPlugins: update on 2026-03-25
Date: Wed, 25 Mar 2026 15:48:59 +0000
Message-ID: <503414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503414
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- gvfs: 0-unstable-2026-02-16 → 25.5.31-unstable-2026-03-24
  Compare: https://github.com/boydaihungst/gvfs.yazi/compare/9d64595cd5ba669dda27d41a936e748a795e949a...a908b623aef9c93b9921ce9b16cf50f0f3da0091
- mediainfo: 26.1.22-unstable-2026-03-17 → 26.1.22-unstable-2026-03-24
  Compare: https://github.com/boydaihungst/mediainfo.yazi/compare/26a75daabe768347d45aa65be4c75cfb15772ef2...a7febc034d1a5bef73921d1a2b170224549870bd
- starship: 25.4.8-unstable-2025-12-03 → 25.4.8-unstable-2026-03-22
  Compare: https://github.com/Rolv-Apneseth/starship.yazi/compare/eca186171c5f2011ce62712f95f699308251c749...a83710153ab5625a64ef98d55e6ddad480a3756f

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
GitHub: https://github.com/NixOS/nixpkgs/pull/503414
base-commit: 1bcf59757a1a3da6ae628ce4039cd8cdd67a5245
