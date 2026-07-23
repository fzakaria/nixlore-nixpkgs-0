From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/19] electron-chromedriver_41: 41.10.2 -> 41.10.3
Date: Thu, 23 Jul 2026 12:51:01 +0000
Message-ID: <544849.patch.52a7fdd51b24@nixpkgs.nixlore.dev>
In-Reply-To: <544849@nixpkgs.nixlore.dev>
References: <544849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544849/commits/52a7fdd51b24f429b377252b3bfe9340927ad543
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v41.10.3
- Diff: https://github.com/electron/electron/compare/refs/tags/v41.10.2...v41.10.3
---
 .../tools/electron/chromedriver/info.json            | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index 5d9eb73b4cfe..5722e424fe35 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -21,13 +21,13 @@
     },
     "41": {
         "hashes": {
-            "aarch64-darwin": "3d45480f5fa66711cf3cdd7348f176a633b5bc1929b599ce2e6e35f5c9d1c938",
-            "aarch64-linux": "cb96f142d157ab424e140ab308a0568b6f2766738b0b727b4226ec59db03d08f",
-            "armv7l-linux": "fae6c2df7cc424ae4af0e751ab9567a5973edf2cbec13824e53f49e1a27b438e",
-            "headers": "0vblyi2i2ck6dhpm25xkafjmzb59s8d70kdhq2f65rhk73vls671",
-            "x86_64-linux": "fc9fa7a5d009362b367c050f96b4f4b6444da78c40a492bb26dbc51387de8fc4"
+            "aarch64-darwin": "b15b61d91c8d02a9f6a8ba8ec943736103aa0158f61220cda3d51867e72de9ea",
+            "aarch64-linux": "210abfcb3e3c4ab1ebd2eeae6312ecd5fb04c91563df9aa35ab8e2110ea9e6cb",
+            "armv7l-linux": "f5e1aeeb9bbdfa698efc60b44c4e4e0fd0addb52746416789f079889f3da3295",
+            "headers": "1y047hd1yhm4iv8rng1q89fd3x4ry07lfljcbdd5vjfzcnqmgmmr",
+            "x86_64-linux": "ffd42b9ed6809e993e82ea967817b02257c8ca5ff522d6da7c87744aa243658c"
         },
-        "version": "41.10.2"
+        "version": "41.10.3"
     },
     "42": {
         "hashes": {
