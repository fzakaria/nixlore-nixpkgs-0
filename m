From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] electron-chromedriver_43: 43.8.3 -> 43.8.6
Date: Sun, 01 Nov 2026 20:43:50 +0000
Message-ID: <581928.patch.99a708aa1ce6@nixpkgs.nixlore.dev>
In-Reply-To: <581928@nixpkgs.nixlore.dev>
References: <581928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581928/commits/99a708aa1ce6fc5391b0bfc36f6ffc3d9ef0c0cd
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.8.6
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.8.3...v43.8.6
---
 .../tools/electron/chromedriver/info.json            | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index dccd62c08015..86f80e68b9cb 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -41,13 +41,13 @@
     },
     "43": {
         "hashes": {
-            "aarch64-darwin": "37e278ec348a0a97b45f36f9e4a43f6b1f57c6b70baa1e91ec895cac9e912547",
-            "aarch64-linux": "929cda53a3a544cb6a3b03e75e3d0ff9f44c077be89ce0a6c66287199cd51940",
-            "armv7l-linux": "4d35c68f3015b1b12c4cd58744df2e6ca66fd6ef901a76d66f3aaf88a1207d5e",
-            "headers": "1k3idywwl7fxqjxx7i8r5la1h6v4fvmxs4lvfwipxx59vjnmncki",
-            "x86_64-linux": "110d5bf9d1e03841cdc29ae5bb6f997913b02f34de4caeedddf7e2c7b20ee396"
+            "aarch64-darwin": "1a2e7f6fd4b7c2c975b4e0d59f48788841ff60be832d6257ccadeb50dfa0ebd3",
+            "aarch64-linux": "7f06d1ab63ad547b7daf2f1a98713f9e1ad272d5096a64e5b5935e67a1998391",
+            "armv7l-linux": "06279f83086814e23cc2711401d59b6756196eff6667f500a903ff913b4c6230",
+            "headers": "1sw96vz2y7n1kzazh0228j1pz0z8jhk24yp1m1ls6lwxjcixiwvi",
+            "x86_64-linux": "bd70933be73d3eeb8e7e3b51e92796e68c10c66788a214211270174c78f6368e"
         },
-        "version": "43.8.3"
+        "version": "43.8.6"
     },
     "44": {
         "hashes": {
