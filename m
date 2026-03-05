From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firefly-iii: 6.4.22 -> 6.5.9
Date: Thu, 05 Mar 2026 15:32:55 +0000
Message-ID: <496916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496916
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/firefly-iii/firefly-iii/releases/tag/v6.4.23
https://github.com/firefly-iii/firefly-iii/releases/tag/v6.5.0
https://github.com/firefly-iii/firefly-iii/releases/tag/v6.5.1
https://github.com/firefly-iii/firefly-iii/releases/tag/v6.5.2
https://github.com/firefly-iii/firefly-iii/releases/tag/v6.5.3
https://github.com/firefly-iii/firefly-iii/releases/tag/v6.5.4
https://github.com/firefly-iii/firefly-iii/releases/tag/v6.5.5
https://github.com/firefly-iii/firefly-iii/releases/tag/v6.5.6
https://github.com/firefly-iii/firefly-iii/releases/tag/v6.5.7
https://github.com/firefly-iii/firefly-iii/releases/tag/v6.5.8
https://github.com/firefly-iii/firefly-iii/releases/tag/v6.5.9

Updated to PHP 8.5 (as required by firefly 6.5.0)

Closes #497381

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/496916
base-commit: ca19b8723ae9bbb4438c99704cc4533c42635854
