From: "rayhem" <rayhem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] claurst: init at 0.1.7
Date: Fri, 28 Aug 2026 17:32:43 +0000
Message-ID: <557454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557454
X-GitHub-Login: rayhem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add claurst, an open-source, multi-provider terminal coding agent built from the ground up in Rust.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [  ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/557454
base-commit: 9cf6da1cb2e226c2d5b51edc6c5c3843e54c92c1
