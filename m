From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/32] pkgs/: Remove kranzes from maintainers of multiple packages
Date: Thu, 15 Jan 2026 09:09:05 +0000
Message-ID: <480301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480301
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Affected packages:
- **jellyfin-desktop: Remove kranzes from maintainers**
- **age-plugin-tpm: Remove kranzes from maintainers**
- **cargo-wizard: Remove kranzes from maintainers**
- **crate2nix: Remove kranzes from maintainers**
- **edwood: Remove kranzes from maintainers**
- **grafana-to-ntfy: Remove kranzes from maintainers**
- **komorebi: Remove kranzes from maintainers**
- **libdovi: Remove kranzes from maintainers**
- **libfreeaptx: Remove kranzes from maintainers**
- **mattermost: Remove kranzes from maintainers**
- **mpd-discord-rpc: Remove kranzes from maintainers**
- **nextcloud-client: Remove kranzes from maintainers**
- **pam_rssh: Remove kranzes from maintainers**
- **ristate: Remove kranzes from maintainers**
- **rush-parallel: Remove kranzes from maintainers**
- **szyszka: Remove kranzes from maintainers**
- **vial: Remove kranzes from maintainers**
- **pipewire: Remove kranzes from maintainers**
- **python3Packages.aiohttp-sse-client: Remove kranzes from maintainers**
- **python3Packages.calysto-scheme: Remove kranzes from maintainers**
- **python3Packages.calysto: Remove kranzes from maintainers**
- **python3Packages.cryptolyzer: Remove kranzes from maintainers**
- **python3Packages.cryptoparser: Remove kranzes from maintainers**
- **python3Packages.githubkit: Remove kranzes from maintainers**
- **python3Packages.glad2: Remove kranzes from maintainers**
- **python3Packages.hid-parser: Remove kranzes from maintainers**
- **python3Packages.image-go-nord: Remove kranzes from maintainers**
- **python3Packages.moddb: Remove kranzes from maintainers**
- **python3Packages.oauth2-client: Remove kranzes from maintainers**
- **python3Packages.pyrate-limiter: Remove kranzes from maintainers**
- **python3Packages.yasi: Remove kranzes from maintainers**
- **sshx: Remove kranzes from maintainers**

These are packages which I no longer use (for the most part). I will slowly pick up new packages to maintain.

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
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/480301
base-commit: 81a13d2229495ba4414d57032c67f4bb64649ed8
