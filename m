From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/16] various: gnome-circle 2026-03-14 updates
Date: Sat, 14 Mar 2026 19:47:07 +0000
Message-ID: <499900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499900
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diffs:
- clairvoyant: https://github.com/cassidyjames/clairvoyant/compare/3.1.10...3.1.12
- commit: https://github.com/sonnyp/Commit/compare/v4.4...v4.5
- curtail: https://github.com/Huluti/Curtail/compare/1.15.0...1.15.1
- elastic: https://gitlab.gnome.org/World/elastic/-/compare/0.1.9...1.0.1?from_project_id=14124
- exercise-timer: https://github.com/mfep/exercise-timer/compare/v1.8.5...v1.9.1
- gnome-decoder: https://gitlab.gnome.org/World/decoder/-/compare/0.8.0...0.8.1?from_project_id=13930
- gnome-graphs: https://gitlab.gnome.org/World/Graphs/-/compare/v1.8.4...v1.8.7?from_project_id=30094
- gnome-secrets: https://gitlab.gnome.org/World/secrets/-/compare/12.0...12.3?from_project_id=4356
- identity: https://gitlab.gnome.org/YaLTeR/identity/-/compare/v25.03...v25.10.1?from_project_id=12785
- iotas: https://gitlab.gnome.org/World/iotas/-/compare/0.12.5...0.12.7?from_project_id=20110
- junction: https://github.com/sonnyp/Junction/compare/v1.9...v1.12
- komikku: https://codeberg.org/valos/Komikku/compare/v1.103.0...v1.105.0
- lorem: https://gitlab.gnome.org/World/design/lorem/-/compare/1.5...1.6?from_project_id=16770
- shortwave: https://gitlab.gnome.org/World/Shortwave/-/compare/5.0.0...5.1.0?from_project_id=5767
- switcheroo: https://github.com/adhami3310/Switcheroo/compare/v2.2.0...v2.5.2
- tangram: https://github.com/sonnyp/Tangram/compare/v3.4...v3.5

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
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/499900
base-commit: baad4084b68e5eb99222fd7c98e046b3751dbbdc
