From: "noahpro99" <noahpro99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tofi-emoji: add tofi-emoji package
Date: Fri, 17 Oct 2025 09:34:14 +0000
Message-ID: <452873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452873
X-GitHub-Login: noahpro99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Adds \`tofi-emoji\`, a minimal emoji picker for Wayland using tofi. It copies emoji glyphs to the clipboard or types them directly into applications.

**Homepage:** https://github.com/noahpro99/tofi-emoji

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at \`passthru.tests\`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and \"core\" functionality.
- [ ] Ran \`nixpkgs-review\` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in \`./result/bin/\`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/452873
base-commit: e1630ddae34a8337afbb65dcf003eec97cc1aede
