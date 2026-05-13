From: "vernalan" <vernalan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] termrex: init at 1.0.2
Date: Wed, 13 May 2026 01:42:14 +0000
Message-ID: <519610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519610
X-GitHub-Login: vernalan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
Add [termrex](https://github.com/SATYADAHAL/termrex), a terminal-based endless runner game inspired by the Chrome Dino offline game. Written in C++17, no external dependencies.
## Things done
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests
  - [ ] Package tests
  - [ ] Tests in lib/tests or pkgs/test
- [x] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files (`./result/bin/termrex --help`, `--version`).
- Nixpkgs Release Notes
  - [ ] Package update
- NixOS Release Notes
  - [ ] Module addition
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/519610
base-commit: 8181cddbbcf8332aa5e259e5dd90525f98a6c18c
