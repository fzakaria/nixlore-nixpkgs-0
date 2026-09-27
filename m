From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.opendal: 0.46.0 -> 0.47.12
Date: Sun, 27 Sep 2026 11:41:35 +0000
Message-ID: <567447.patch.9cb1d67afa75@nixpkgs.nixlore.dev>
In-Reply-To: <567447@nixpkgs.nixlore.dev>
References: <567447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567447/commits/9cb1d67afa75a52c7f8d871316c884a154cb15d3
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/apache/opendal/compare/v0.46.0...v0.59.5
Co-authored-by: Gaétan Lepage <gaetan@glepage.com>
---
 .../python-modules/opendal/Cargo.lock         | 9630 ++++++++++++-----
 .../python-modules/opendal/default.nix        |    8 +-
 2 files changed, 6644 insertions(+), 2994 deletions(-)

[nixlore: this patch is 308297 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/python-modules/opendal/Cargo.lock b/pkgs/development/python-modules/opendal/Cargo.lock
diff --git a/pkgs/development/python-modules/opendal/default.nix b/pkgs/development/python-modules/opendal/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/9cb1d67afa75a52c7f8d871316c884a154cb15d3.patch
