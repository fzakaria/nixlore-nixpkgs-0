From: "josecg23" <josecg23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mattermost: update patches
Date: Mon, 06 Jul 2026 03:34:48 +0000
Message-ID: <538858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538858
X-GitHub-Login: josecg23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update Mattermost user-limit and free-banner patches.
Necessary for [PR #538446](https://github.com/NixOS/nixpkgs/pull/538446#issuecomment-4884692995)

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/538858
base-commit: 619a6f88ac99f4a4b1a1c2f5700e09e7a37db12d
