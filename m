From: "ehrenschwan-gh" <ehrenschwan-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] argonaut: init at 2.14.1
Date: Thu, 25 Dec 2025 11:17:50 +0000
Message-ID: <474068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474068
X-GitHub-Login: ehrenschwan-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[`argonaut`](https://github.com/darksworm/argonaut) is a tui program for working with ArgoCD. A kubernetes continous delivery platform. It is similar in design to [`k9s`](https://github.com/derailed/k9s)

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/474068
base-commit: c7802e9cf4c57c8348cca7396b641430e0fd9ec0
