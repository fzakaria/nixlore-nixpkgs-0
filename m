From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pixiv-multiplatform: init at 1.8.7
Date: Sat, 07 Mar 2026 04:51:37 +0000
Message-ID: <497448.patch.663e96f64212@nixpkgs.nixlore.dev>
In-Reply-To: <497448@nixpkgs.nixlore.dev>
References: <497448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497448/commits/663e96f6421269ea37abe325bbeb26b1c621ff91
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 pkgs/by-name/pi/pixiv-multiplatform/deps.json | 5276 +++++++++++++++++
 .../disable-android-native-build.patch        |   26 +
 .../pi/pixiv-multiplatform/package.nix        |  189 +
 3 files changed, 5491 insertions(+)
 create mode 100644 pkgs/by-name/pi/pixiv-multiplatform/deps.json
 create mode 100644 pkgs/by-name/pi/pixiv-multiplatform/disable-android-native-build.patch
 create mode 100644 pkgs/by-name/pi/pixiv-multiplatform/package.nix

[nixlore: this patch is 268040 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/pi/pixiv-multiplatform/deps.json b/pkgs/by-name/pi/pixiv-multiplatform/deps.json
diff --git a/pkgs/by-name/pi/pixiv-multiplatform/disable-android-native-build.patch b/pkgs/by-name/pi/pixiv-multiplatform/disable-android-native-build.patch
diff --git a/pkgs/by-name/pi/pixiv-multiplatform/package.nix b/pkgs/by-name/pi/pixiv-multiplatform/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/663e96f6421269ea37abe325bbeb26b1c621ff91.patch
