From: "jrasanen" <jrasanen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bruno{,-cli}: 3.0.2 -> 3.1.1
Date: Wed, 18 Feb 2026 13:13:11 +0000
Message-ID: <491758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491758
X-GitHub-Login: jrasanen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Releases

- v3.1.0: https://github.com/usebruno/bruno/releases/tag/v3.1.0
- v3.1.1: https://github.com/usebruno/bruno/releases/tag/v3.1.1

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/491758
base-commit: b38f24b4a78469fa058a1c2f1e2146427df0647c
