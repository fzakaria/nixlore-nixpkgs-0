From: "Ra77a3l3-jar" <Ra77a3l3-jar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] steelix: init at 25.07-unstable-2026-03-01
Date: Sun, 22 Feb 2026 15:42:22 +0000
Message-ID: <493073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493073
X-GitHub-Login: Ra77a3l3-jar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Steelix is a fork of the Helix text editor that adds Steel (Scheme) scripting support. This package provides an easy installation method for users wanting to try Steel scripting in Helix without needing a Rust toolchain or building from source.
.
# Things done
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests in nixos/tests.
  - [ ] Package tests at passthru.tests.
  - [ ] Tests in lib/tests or pkgs/test for functions and "core" functionality.
- [x] Ran nixpkgs-review on this PR. See nixpkgs-review usage.
- [x] Tested basic functionality of all binary files, usually in ./result/bin/.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/493073
base-commit: 71ca7dd2dbbb8c6bdb5490a50443983c71217b12
