From: "ern775" <eren.demir2479090@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solidtime-desktop: fix build
Date: Wed, 22 Apr 2026 11:03:36 +0000
Message-ID: <512338.patch.130ba0070e70@nixpkgs.nixlore.dev>
In-Reply-To: <512338@nixpkgs.nixlore.dev>
References: <512338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512338/commits/130ba0070e70fe9fdf5db4c26f11b1f2671e2d60
X-GitHub-Login: ern775
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../so/solidtime-desktop/missing-hashes.patch | 11157 ++++++++++++++++
 pkgs/by-name/so/solidtime-desktop/package.nix |    41 +-
 2 files changed, 11185 insertions(+), 13 deletions(-)
 create mode 100644 pkgs/by-name/so/solidtime-desktop/missing-hashes.patch

[nixlore: this patch is 520750 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/so/solidtime-desktop/missing-hashes.patch b/pkgs/by-name/so/solidtime-desktop/missing-hashes.patch
diff --git a/pkgs/by-name/so/solidtime-desktop/package.nix b/pkgs/by-name/so/solidtime-desktop/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/130ba0070e70fe9fdf5db4c26f11b1f2671e2d60.patch
