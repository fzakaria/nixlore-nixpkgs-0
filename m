From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] electron-chromedriver_41: 41.9.1 -> 41.10.2
Date: Thu, 23 Jul 2026 12:50:52 +0000
Message-ID: <544849.patch.65fb975e2efc@nixpkgs.nixlore.dev>
In-Reply-To: <544849@nixpkgs.nixlore.dev>
References: <544849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544849/commits/65fb975e2efc9eba6fa5f6a387b01c3798fcb403
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v41.10.2
- Diff: https://github.com/electron/electron/compare/refs/tags/v41.9.1...v41.10.2
---
 .../tools/electron/chromedriver/info.json            | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index 593b0f9d3572..91d6c9af58f7 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -21,13 +21,13 @@
     },
     "41": {
         "hashes": {
-            "aarch64-darwin": "d270db29c9bd72cb796600510283ff3ba3a57b454a3565508492fa590eec2df5",
-            "aarch64-linux": "bf33e3258036e2fff74795be213060858fdf37f2c61ddfe551289697d7d8b528",
-            "armv7l-linux": "0e65fd875ce97a9bc9241bd7c3476bcdccd22b90da2bc9d5bff6282372c55efe",
-            "headers": "115rlwjj5yyn4ic9acih1q5x29k5q7fz8q82c0ab7prfi01f9y6h",
-            "x86_64-linux": "6060783bb08fc89cececf9731290b3f22b6ff847b2577f5cbd768ee8bb3fdee3"
+            "aarch64-darwin": "3d45480f5fa66711cf3cdd7348f176a633b5bc1929b599ce2e6e35f5c9d1c938",
+            "aarch64-linux": "cb96f142d157ab424e140ab308a0568b6f2766738b0b727b4226ec59db03d08f",
+            "armv7l-linux": "fae6c2df7cc424ae4af0e751ab9567a5973edf2cbec13824e53f49e1a27b438e",
+            "headers": "0vblyi2i2ck6dhpm25xkafjmzb59s8d70kdhq2f65rhk73vls671",
+            "x86_64-linux": "fc9fa7a5d009362b367c050f96b4f4b6444da78c40a492bb26dbc51387de8fc4"
         },
-        "version": "41.9.1"
+        "version": "41.10.2"
     },
     "42": {
         "hashes": {
