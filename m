From: "Oxy8" <Oxy8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] protege: 5.6.4 -> 5.6.8
Date: Fri, 26 Dec 2025 19:04:52 +0000
Message-ID: <474406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474406
X-GitHub-Login: Oxy8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Protege 5.6.4 -> 5.6.8

Changelog: https://github.com/protegeproject/protege-distribution/releases/tag/protege-5.6.8

Updated the package to the latest version and regenerated enforce-plugin-versions.patch to match the new pom.xml structure.


- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/474406
base-commit: e1e99ecac4cc322073db24b5550799fd79db9b09
