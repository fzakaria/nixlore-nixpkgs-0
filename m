From: "ritishDas" <ritishDas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] added-astm
Date: Sun, 16 Nov 2025 05:30:01 +0000
Message-ID: <462139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462139
X-GitHub-Login: ritishDas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds a new package: **astm**.

`astm` is a CLI tool for managing templates and project starters.
It is packaged as a simple derivation .
No existing packages are modified.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

- Tested, as applicable:
  - [ ] NixOS tests
  - [ ] Package tests (`passthru.tests`)
  - [ ] lib/tests or pkgs/test
- [x] Tested basic functionality of binary files in `./result/bin/astm`
- [ ] Ran `nixpkgs-review` on this PR
- Nixpkgs Release Notes
  - [ ] Package update
- NixOS Release Notes
  - [ ] Module addition
  - [ ] Module update

Fits `CONTRIBUTING.md`, `pkgs/README.md`, and `maintainers/README.md`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/462139
base-commit: 2bb9553edc9e5b15e007e15d2b5e9f42a23fbb3c
