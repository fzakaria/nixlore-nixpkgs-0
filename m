From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] add spec-cleaner utility -- a linter for RPM spec files
Date: Fri, 06 Nov 2026 17:20:21 +0000
Message-ID: <584095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584095
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds `spec-cleaner` as well as one additional python library that's required for the build.

The test suites of both build succeed fine -- tested on NixOS unstable. I have verified that the produced executable works as expected.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/584095
base-commit: 1a04a224938e97a7a4d4d5bfb36a4099f9c6ab21
