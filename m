From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] python3Packages.huggingface-hub: 0.35.3 -> 1.3.3; python3Packages.transformers: 4.57.6 -> 5.0.0; python3Packages.lerobot: 0.4.2 -> 0.4.3
Date: Sun, 07 Dec 2025 20:03:02 +0000
Message-ID: <468769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468769
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- **python3Packages.huggingface-hub: 1.3.2 -> 1.3.3**
  - Diff: https://github.com/huggingface/huggingface_hub/compare/v1.3.2...v1.3.3
  - Changelog: https://github.com/huggingface/huggingface_hub/releases/tag/v1.3.3
- **python3Packages.transformers: 4.57.6 -> 5.0.0**
  - Diff: https://github.com/huggingface/transformers/compare/v4.57.6...v5.0.0
  - Changelog: https://github.com/huggingface/transformers/releases/tag/v5.0.0
- **python3Packages.lerobot: 0.4.2 -> 0.4.3**
  - Diff: https://github.com/huggingface/lerobot/compare/v0.4.2...v0.4.3
  - Changelog: https://github.com/huggingface/lerobot/releases/tag/v0.4.3

cc @osbm

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/468769
base-commit: 3a23674ea1cb7cd2754a91d1a124d6c7a5c6e7ad
