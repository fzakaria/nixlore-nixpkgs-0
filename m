From: "marijnvanderhorst" <marijnvanderhorst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] jetbrains-toolbox: 3.1.0.62320 -> 3.3.1.75249
Date: Wed, 11 Mar 2026 21:51:45 +0000
Message-ID: <499046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499046
X-GitHub-Login: marijnvanderhorst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update `jetbrains-toolbox` from `3.1.0.62320` to `3.3.1.75249`.

This update brings the package to the latest release of the JetBrains Toolbox App. Detailed release notes and bug fixes can be found on [YouTrack](https://youtrack.jetbrains.com/releaseNotes?title=Toolbox%20App%203.1.0%20-%3E%203.3.1%20Release%20Notes&q=in:%20TBX%20Fix%20versions:%203.1.1,%203.1.2,%203.2,%203.3,%203.3.1%20%23Resolved%20-Duplicate%20-Answered).

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `e970fa56d6deae4db6542989ae0ce8212a04e279`

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- jetbrains-toolbox

---
GitHub: https://github.com/NixOS/nixpkgs/pull/499046
base-commit: 447b29d00c4fc77113ff06d2328ded1b0c98851c
