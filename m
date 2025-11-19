From: "gnuvalerie" <gnuvalerie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nitchrevived: init
Date: Wed, 19 Nov 2025 17:02:58 +0000
Message-ID: <463239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463239
X-GitHub-Login: gnuvalerie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a new package `nitchrevived`, an incredibly fast system fetch written in Nim.  
Homepage: https://github.com/gnuvalerie/nitchrevived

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
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
---

Add a :+1: [reaction] to [pull requests you find important].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/463239
base-commit: dc205f7b4fdb04c8b7877b43edb7b73be7730081
