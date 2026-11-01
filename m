From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] electron-chromedriver_43: 43.8.6 -> 43.8.7
Date: Sun, 01 Nov 2026 20:43:57 +0000
Message-ID: <581928.patch.0c701a84b470@nixpkgs.nixlore.dev>
In-Reply-To: <581928@nixpkgs.nixlore.dev>
References: <581928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581928/commits/0c701a84b470099b2a918ebb4e78e09882256ca2
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.8.7
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.8.6...v43.8.7
---
 pkgs/development/tools/electron/chromedriver/info.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index 5c17b59a37d5..8d189f1f7c46 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -41,13 +41,13 @@
     },
     "43": {
         "hashes": {
-            "aarch64-darwin": "1a2e7f6fd4b7c2c975b4e0d59f48788841ff60be832d6257ccadeb50dfa0ebd3",
-            "aarch64-linux": "7f06d1ab63ad547b7daf2f1a98713f9e1ad272d5096a64e5b5935e67a1998391",
-            "armv7l-linux": "06279f83086814e23cc2711401d59b6756196eff6667f500a903ff913b4c6230",
+            "aarch64-darwin": "23609fcd0adf12b6e496b30d318c1ca7e24b8c5ecebc5309f1910e2bd658b148",
+            "aarch64-linux": "e5a1ee853c7903b0b7dbfe1e25d0af5d8cf9f24e1c6b9fa5c006b3d3f6842425",
+            "armv7l-linux": "82020fd76a4ca530d8f576aafdbbd5adf7946717263d788b28d67f06b1b5daeb",
             "headers": "1sw96vz2y7n1kzazh0228j1pz0z8jhk24yp1m1ls6lwxjcixiwvi",
-            "x86_64-linux": "bd70933be73d3eeb8e7e3b51e92796e68c10c66788a214211270174c78f6368e"
+            "x86_64-linux": "6470f7532e45f6cfdc1b8f18cb29c780585d6791cad4b21161b3c8d37c75d74a"
         },
-        "version": "43.8.6"
+        "version": "43.8.7"
     },
     "44": {
         "hashes": {
