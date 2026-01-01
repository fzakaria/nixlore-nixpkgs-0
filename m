From: "anaclumos" <anaclumos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] heptabase: update to 1.82.4
Date: Thu, 01 Jan 2026 11:05:59 +0000
Message-ID: <475857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475857
X-GitHub-Login: anaclumos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Bump heptabase to 1.82.4.
- Update AppImage source URL and sha256.

https://github.com/heptameta/project-meta/issues/3


Changelog:
- https://wiki.heptabase.com/changelog (v1.82.4, 2025-12-30)
- https://github.com/heptameta/project-meta/releases/tag/v1.82.4

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests in nixos/tests.
  - [ ] Package tests at passthru.tests.
  - [ ] Tests in lib/tests or pkgs/test for functions and "core" functionality.
- [ ] Ran nixpkgs-review on this PR.
- [ ] Tested basic functionality of all binary files in ./result/bin/.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/475857
base-commit: c9dbfd0482cdcfd0379184e7c9abb57781db8929
