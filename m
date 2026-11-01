From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cliproxyapi: 8.0.48 -> 8.0.60
Date: Sun, 01 Nov 2026 06:25:03 +0000
Message-ID: <581661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581661
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **cliproxyapi: 8.0.48 -> 8.0.60**
- **cliproxyapi: add moraxyc as maintainer**

Changelog: https://github.com/router-for-me/CLIProxyAPI/releases/tag/v8.0.49
Changelog: https://github.com/router-for-me/CLIProxyAPI/releases/tag/v8.0.50
Changelog: https://github.com/router-for-me/CLIProxyAPI/releases/tag/v8.0.51
Changelog: https://github.com/router-for-me/CLIProxyAPI/releases/tag/v8.0.52
Changelog: https://github.com/router-for-me/CLIProxyAPI/releases/tag/v8.0.53
Changelog: https://github.com/router-for-me/CLIProxyAPI/releases/tag/v8.0.54
Changelog: https://github.com/router-for-me/CLIProxyAPI/releases/tag/v8.0.55
Changelog: https://github.com/router-for-me/CLIProxyAPI/releases/tag/v8.0.56
Changelog: https://github.com/router-for-me/CLIProxyAPI/releases/tag/v8.0.57
Changelog: https://github.com/router-for-me/CLIProxyAPI/releases/tag/v8.0.58
Changelog: https://github.com/router-for-me/CLIProxyAPI/releases/tag/v8.0.59
Changelog: https://github.com/router-for-me/CLIProxyAPI/releases/tag/v8.0.60

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/581661
base-commit: 6db64508a7d6e9e945150acc0973efa6469b318b
