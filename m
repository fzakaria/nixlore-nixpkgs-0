From: "HadziqM" <HadziqM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] hx-lsp: init at 0.2.11
Date: Fri, 19 Sep 2025 02:47:17 +0000
Message-ID: <444199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444199
X-GitHub-Login: HadziqM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add hx-lsp 0.2.11, the LSP server snippet for Helix editor

hx-lsp provides language server functionality to use snippet for the Helix text editor.
Homepage: https://github.com/erasin/hx-lsp
License: MIT


- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nix-build` locally, binary works (`./result/bin/hx-lsp --help`)
- Nixpkgs Release Notes
  - [ ] Package update: N/A (new package)
- NixOS Release Notes
  - [ ] Module addition: N/A
  - [ ] Module update: N/A
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/444199
base-commit: e8fd2a575e2871d7e9e54cce162c571a1ab73909
