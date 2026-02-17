From: "aszenz" <aszenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [25.11] phpExtensions.xdebug: 3.4.7 -> 3.5.1
Date: Tue, 17 Feb 2026 12:37:44 +0000
Message-ID: <491379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491379
X-GitHub-Login: aszenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of #469818 and #487970 to release-25.11.

Updates `phpExtensions.xdebug` from 3.4.7 to 3.5.1.

- [xdebug 3.5.0 changelog](https://github.com/xdebug/xdebug/releases/tag/3.5.0)
- [xdebug 3.5.1 changelog](https://github.com/xdebug/xdebug/releases/tag/3.5.1)

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested, as applicable
- [ ] Ran `nixpkgs-review` on this PR
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/491379
base-commit: 27ec87122e73e8c6f5f0f6d8d4bd2fca3c9c3b99
