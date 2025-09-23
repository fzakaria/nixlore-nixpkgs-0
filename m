From: "lesbiannix" <lesbiannix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] openseachest: 24.08.1 -> 25.05.2
Date: Tue, 23 Sep 2025 04:07:21 +0000
Message-ID: <445404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445404
X-GitHub-Login: lesbiannix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport openseachest from 24.08.1 to 25.05.2 as requested in #445148.

This updates the package to the latest version available in master.

Resolves #445148

## Things done
- [x] Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/445404
base-commit: bd8736b95b1a9170a7dcfd1c39e6bb3348f9c357
