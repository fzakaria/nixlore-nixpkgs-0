From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] element-desktop: 1.11.108 -> 1.11.109
Date: Sun, 17 Aug 2025 17:03:31 +0000
Message-ID: <434509.patch.c47658051517@nixpkgs.nixlore.dev>
In-Reply-To: <434509@nixpkgs.nixlore.dev>
References: <434509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434509/commits/c476580515177e9b7221f22dbdb98ade8542f005
X-GitHub-Login: wiwiwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/element-hq/element-desktop/releases/tag/v1.11.109
Full changelog: https://github.com/element-hq/element-desktop/compare/v1.11.108...v1.11.109

(cherry picked from commit 1a016b8985359291f9e9c51358f34c75ffd4ca83)
---
 pkgs/by-name/el/element-desktop/element-desktop-pin.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/el/element-desktop/element-desktop-pin.nix b/pkgs/by-name/el/element-desktop/element-desktop-pin.nix
index 862c871763c6..46a95689ea60 100644
--- a/pkgs/by-name/el/element-desktop/element-desktop-pin.nix
+++ b/pkgs/by-name/el/element-desktop/element-desktop-pin.nix
@@ -1,7 +1,7 @@
 {
-  "version" = "1.11.108";
+  "version" = "1.11.109";
   "hashes" = {
-    "desktopSrcHash" = "sha256-7qG2QyOgq2ATyXsr5jLxngxXvVaw52GYOD1LiUCGNNo=";
-    "desktopYarnHash" = "sha256-QLsKY0tDeY5dp6VLiPZhawa54SI2/A0W6UE0NoJ5dng=";
+    "desktopSrcHash" = "sha256-4M+1wOwyMVRdzXpgdBi9Fi4WM7MMypDHAOcifk3iejI=";
+    "desktopYarnHash" = "sha256-uff/bOv3Gs/fNk9oPbE0X7EjftrIr7p/wSLgv8SDzkg=";
   };
 }
