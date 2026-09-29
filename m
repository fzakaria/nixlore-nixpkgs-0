From: "avlnoir" <avlnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rnr: adopt
Date: Tue, 29 Sep 2026 03:17:59 +0000
Message-ID: <568097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568097
X-GitHub-Login: avlnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adopt `rnr` as maintainer.

Refs #458096.

Tested:
- `nix-build lib/tests/maintainers.nix`
- `nix-build -A rnr`
- `./result/bin/rnr --version`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/568097
base-commit: fb94dc6ea11fbc1c30072824b2db95212500754b
