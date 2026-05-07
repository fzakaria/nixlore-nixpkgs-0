From: "danrobi11" <danrobi11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] ratpoison: 1.4.9 -> 1.4.10-beta
Date: Thu, 07 May 2026 10:49:16 +0000
Message-ID: <517628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517628
X-GitHub-Login: danrobi11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Changes
- Bump ratpoison from 1.4.9 to 1.4.10-beta (official Savannah commit a34577dd).
- The beta version includes XRandR improvements, `%x` format specifier support, and other fixes.
- Add myself (@danrobi11) as maintainer.

## Tested
- Built successfully on NixOS 25.11 with `nix-build`.
- Binary reports `ratpoison 1.4.10-beta`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/517628
base-commit: 87c6953ec363e1f07740fd5a942a4f54697a2243
