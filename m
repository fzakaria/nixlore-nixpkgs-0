From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yaziPlugins: update on 2025-07-24
Date: Thu, 24 Jul 2025 21:47:12 +0000
Message-ID: <428165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428165
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update summary: 23 plugins updated out of 34 checked

Updated plugins:
  - chmod: 25.5.28-unstable-2025-05-28 → 25.5.31-unstable-2025-06-26
  - git: 25.5.28-unstable-2025-05-28 → 25.5.31-unstable-2025-07-05
  - glow: 0-unstable-2025-04-15 → 0-unstable-2025-06-13
  - jump-to-char: 25.5.28-unstable-2025-05-28 → 25.5.31-unstable-2025-06-18
  - lsar: 25.5.28-unstable-2025-05-28 → 25.5.31-unstable-2025-06-18
  - mactag: 25.5.28-unstable-2025-05-28 → 25.5.31-unstable-2025-07-02
  - mediainfo: 25.5.31-unstable-2025-06-05 → 25.5.31-unstable-2025-07-19
  - mime-ext: 25.5.28-unstable-2025-05-28 → 25.5.31-unstable-2025-06-18
  - mount: 25.5.28-unstable-2025-06-11 → 25.5.31-unstable-2025-07-02
  - ouch: 0-unstable-2025-06-10 → 0-unstable-2025-07-13
  - piper: 25.5.28-unstable-2025-05-28 → 25.5.31-unstable-2025-06-21
  - projects: 0-unstable-2025-06-03 → 0-unstable-2025-06-19
  - relative-motions: 25.5.28-unstable-2025-06-05 → 25.5.28-unstable-2025-07-09
  - restore: 25.5.31-unstable-2025-06-05 → 25.5.31-unstable-2025-07-11
  - smart-enter: 25.5.28-unstable-2025-05-28 → 25.5.31-unstable-2025-06-18
  - smart-filter: 25.5.28-unstable-2025-05-28 → 25.5.31-unstable-2025-07-23
  - smart-paste: 25.5.28-unstable-2025-05-28 → 25.5.31-unstable-2025-06-18
  - starship: 25.4.8-unstable-2025-06-01 → 25.4.8-unstable-2025-07-08
  - toggle-pane: 25.5.28-unstable-2025-05-28 → 25.5.31-unstable-2025-06-18
  - vcs-files: 25.5.28-unstable-2025-05-28 → 25.5.31-unstable-2025-06-18
  - yatline: 0-unstable-2025-06-11 → 25.5.31-unstable-2025-06-12

Failed to update 3 plugins:
  - gitui: Error fetching plugin content: 404 Client Error: Not Found for url:
https://raw.githubusercontent.com/gclarkjr5/gitui.yazi/main/main.lua
  - miller: Error fetching plugin content: 404 Client Error: Not Found for url:
https://raw.githubusercontent.com/Reledia/miller.yazi/main/main.lua
  - wl-clipboard: Error fetching plugin content: 404 Client Error: Not Found for url:
https://raw.githubusercontent.com/grappas/wl-clipboard.yazi/master/main.lua

## Things done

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
GitHub: https://github.com/NixOS/nixpkgs/pull/428165
base-commit: 7d280a849b31aa253ff7e5fb54aa7f002bc272ab
