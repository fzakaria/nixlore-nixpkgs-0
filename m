From: "nilo85" <nilo85@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] immich: 1.143.1 -> 1.144.1
Date: Tue, 30 Sep 2025 22:23:53 +0000
Message-ID: <447599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447599
X-GitHub-Login: nilo85
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated unstable immich 1.143.1 to 1.144.1

https://github.com/immich-app/immich/releases

Changelog of Immich:
What's Changed
🚀 Features
feat: show motion photo icon on mobile timeline tile by @bwees in https://github.com/immich-app/immich/pull/22454
🐛 Bug fixes
fix(server): update libmimalloc path by @mertalev in https://github.com/immich-app/immich/pull/22345
fix: ios export sqlite db by @shenlong-tanwen in https://github.com/immich-app/immich/pull/22369
fix: map attribution and other styling by @bwees in https://github.com/immich-app/immich/pull/22303
fix: delete temp file on iOS after upload by @shenlong-tanwen in https://github.com/immich-app/immich/pull/22364
fix(mobile): load local thumbnails in album timeline by @mertalev in https://github.com/immich-app/immich/pull/22329
fix(mobile): scrubbing mode on scroll to date event by @mertalev in https://github.com/immich-app/immich/pull/22390
fix: local assets should not be added to album by @bwees in https://github.com/immich-app/immich/pull/22304
feat(mobile): add unstack button by @shenlong-tanwen in https://github.com/immich-app/immich/pull/21869
fix: prefer remote images in new timeline by @shenlong-tanwen in https://github.com/immich-app/immich/pull/22452
fix: merged timeline orderby localtime by @shenlong-tanwen in https://github.com/immich-app/immich/pull/22371
fix: process upload only after successful remote sync by @shenlong-tanwen in https://github.com/immich-app/immich/pull/22360
📚 Documentation
feat: docs.immich.app by @zackpollard in https://github.com/immich-app/immich/pull/21819
🌐 Translations
chore(web): update translations by @weblate in https://github.com/immich-app/immich/pull/22343
Full Changelog: https://github.com/immich-app/immich/compare/v1.143.1...v1.144.1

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
GitHub: https://github.com/NixOS/nixpkgs/pull/447599
base-commit: f1e9e252ddc8cde8643059460bc6002e4bd8f138
