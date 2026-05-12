From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opencode-desktop: fix empty window and missing desktop entry
Date: Tue, 12 May 2026 13:52:17 +0000
Message-ID: <519438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519438
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/typedrat/nixpkgs/commit/306470bf7cc8d55f2860f1cf70a801aad43cbd21

Fix by typedrat: cherry-picked from typedrat/nixpkgs@306470b.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests
  - [ ] Package tests (passthru.tests)
  - [ ] Tests in lib/tests or pkgs/test
- [x] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality (`nix build .#opencode-desktop` succeeded).
- [x] Fits CONTRIBUTING.md

Co-authored-by: typedrat

---
GitHub: https://github.com/NixOS/nixpkgs/pull/519438
base-commit: 99b5236774c1b7f4b0cd92cdd54771d959b507e7
