From: "Friendliness" <Friendliness@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] elegoo-slicer: init at 1.5.3.5
Date: Tue, 08 Sep 2026 18:19:36 +0000
Message-ID: <561357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561357
X-GitHub-Login: Friendliness
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey there,

This is my first time contributing to Nix and I'm relatively new to using it so I apologize if something's wrong!

Package homepage: https://github.com/elegooofficial/ElegooSlicer
Description: The Elegoo Slicer is an open-source slicer, compatible with most FDM printers.
It's a fork of the Orca slicer but has some specifics for Elegoo's own printers.


## Things done


- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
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
- [x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/561357
base-commit: 2cc2cc7be4ae2ae1a95d5df1da4feb0f0881a7f8
