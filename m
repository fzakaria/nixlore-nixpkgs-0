From: "sophronesis" <sophronesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ultimate-doom-builder: init at 0-unstable-2026-02-01
Date: Fri, 06 Feb 2026 12:43:03 +0000
Message-ID: <487610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487610
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ultimate Doom Builder is an advanced map editor for Doom, Heretic, Hexen, and Strife.
It's a continuation of Doom Builder 2 with many new features and cross-platform support via Mono.

   This package addresses the request in https://github.com/NixOS/nixpkgs/issues/211666

   ## Things done

   - Built on platform:
     - [x] x86_64-linux
     - [ ] aarch64-linux
     - [ ] x86_64-darwin
     - [ ] aarch64-darwin
   - Tested, as applicable:
     - [ ] [NixOS tests] in [nixos/tests] - N/A for this package
     - [ ] [Package tests] at `passthru.tests` - N/A
     - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality - N/A
   - [] Ran `nixpkgs-review` on this PR - Manual review completed (shallow clone issue)
   - [x] Tested basic functionality of all binary files, usually in `./result/bin/`
   - Nixpkgs Release Notes
     - [ ] Package update: when the change is major or breaking - N/A (new package)
   - NixOS Release Notes
     - [ ] Module addition: when adding a new NixOS module - N/A
     - [ ] Module update: when the change is significant - N/A
   - [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs

   [NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
   [Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
   [CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
   [lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
   [maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
   [nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
   [pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
   [pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test"

---
GitHub: https://github.com/NixOS/nixpkgs/pull/487610
base-commit: f84d6f6cd5f17d594439710f40349ba7d0706f4b
