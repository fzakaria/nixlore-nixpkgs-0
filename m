From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] esphome: 2026.6.5 -> 2026.8.0
Date: Thu, 06 Aug 2026 00:55:21 +0000
Message-ID: <549709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549709
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/esphome/esphome/releases/tag/2026.7.0
https://github.com/esphome/esphome/releases/tag/2026.7.1
https://github.com/esphome/esphome/releases/tag/2026.7.2
https://github.com/esphome/esphome/releases/tag/2026.7.3
https://github.com/esphome/esphome/releases/tag/2026.7.4

https://github.com/esphome/device-builder/releases/tag/1.6.2
https://github.com/esphome/device-builder/releases/tag/1.6.3
https://github.com/esphome/device-builder/releases/tag/1.6.4
https://github.com/esphome/device-builder/releases/tag/1.6.5
https://github.com/esphome/device-builder/releases/tag/1.6.6
https://github.com/esphome/device-builder/releases/tag/1.6.7
https://github.com/esphome/device-builder/releases/tag/1.6.8
https://github.com/esphome/device-builder/releases/tag/1.6.9
https://github.com/esphome/device-builder/releases/tag/1.6.10
https://github.com/esphome/device-builder/releases/tag/1.7.0
https://github.com/esphome/device-builder/releases/tag/1.8.0
https://github.com/esphome/device-builder/releases/tag/1.8.1
https://github.com/esphome/device-builder/releases/tag/1.8.2
https://github.com/esphome/device-builder/releases/tag/1.9.0
https://github.com/esphome/device-builder/releases/tag/1.9.1
https://github.com/esphome/device-builder/releases/tag/1.9.2

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/549709
base-commit: eb0b16891e841575f77c31e3698eb047f55c25d8
