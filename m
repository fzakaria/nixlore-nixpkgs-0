From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] electron-chromedriver_40: 40.6.0 -> 40.6.1
Date: Tue, 24 Feb 2026 22:07:32 +0000
Message-ID: <493809.patch.1df704a333ae@nixpkgs.nixlore.dev>
In-Reply-To: <493809@nixpkgs.nixlore.dev>
References: <493809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493809/commits/1df704a333aea85fe7fe593843f104001bab1891
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v40.6.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v40.6.0...v40.6.1
---
 .../tools/electron/chromedriver/info.json          | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index 5cf25729f975..a7f8760d1e98 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -34,13 +34,13 @@
     },
     "40": {
         "hashes": {
-            "aarch64-darwin": "ad21747aeb44c26abaeca3b11a5523ff15bb7cff16db99272ce9827a53f7fb1b",
-            "aarch64-linux": "3994c24b9effcb4bc52786d86025780cdf968b877a5b9d285fa63621987d55b8",
-            "armv7l-linux": "730d69df54cee838a87782ab71e097c98b01e04eb36e7b63e4c50e5a329530ea",
-            "headers": "01bby8wpmh4x3723674jx888k9zsdb5vr6pbp5xyx9595gp4pg2x",
-            "x86_64-darwin": "15fff133f7fc16d7dfbcf88aabc07ffd22bc2f41714cfb58413184d2e2686947",
-            "x86_64-linux": "3a56d535bf3cb2d85a35aaa6161eeeacace10fd765646a9da9295208e917e9b7"
+            "aarch64-darwin": "663afbd34d0a8e74e1c362c68e26f3c0f72c05ceab595930250470a88b4b45c7",
+            "aarch64-linux": "0b7a7f66a8201940bd37e96b51b3e0f538fb4646c15768693e1e0baf3b4392dc",
+            "armv7l-linux": "fb3eda5052cd9653f29b980cd524835f299f22b5dbbcf40cc0e1f708f26b0384",
+            "headers": "1f398chh7m54l6vq52wkcml3r71q2w7kaz1kdl1r8w5pish9gk8i",
+            "x86_64-darwin": "a27f048f9feb2b28a20030f635ffa34c297a560e02a5075e4f7a05662fb68c11",
+            "x86_64-linux": "8d93ee3ad02500190c9a9ebbd11c721f2f266498abbe7c2795e645141e726f4f"
         },
-        "version": "40.6.0"
+        "version": "40.6.1"
     }
 }
