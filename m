From: "DmitrySkibitsky" <DmitrySkibitsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] spotifast: 0.12.0 -> 0.13.0
Date: Tue, 13 Oct 2026 16:24:13 +0000
Message-ID: <573650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573650
X-GitHub-Login: DmitrySkibitsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Update `spotifast` from 0.12.0 to 0.13.0.

Release notes: https://github.com/crmne/spotifast/releases/tag/v0.13.0

## Pull request template

- [x] Tested using sandboxing (nix.conf: `sandbox = true` on Linux, on by default)
- [ ] Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside nixos/tests) — no NixOS test exists for this package
- [x] Tested compilation of all pkgs that depend on this change using `nixpkgs-review`
- [x] Tested execution of all binary files (usually in `./result/bin/`) — `spotifast --version` reports 0.13.0
- [x] Meets Nixpkgs contribution standards

## AI disclosure

This PR was prepared with the assistance of Claude Code (Claude Sonnet 5.5). All changes were
reviewed and are understood by me before submission. See the `Assisted-by:` trailer on the commit.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/573650
base-commit: 3b583d8aa01b952a9a9cf7ee189af5f85e272b57
