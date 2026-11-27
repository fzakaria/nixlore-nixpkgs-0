From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] electron_45-bin: 45.4.1 -> 45.5.0
Date: Fri, 27 Nov 2026 09:30:34 +0000
Message-ID: <594040.patch.e3fc2850fe9a@nixpkgs.nixlore.dev>
In-Reply-To: <594040@nixpkgs.nixlore.dev>
References: <594040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594040/commits/e3fc2850fe9a1ca2d817384a197575ab90449209
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v45.5.0
- Diff: https://github.com/electron/electron/compare/refs/tags/v45.4.1...v45.5.0
---
 pkgs/development/tools/electron/binary/info.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index ff4256d5df39..20d8a519f2d7 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -60,11 +60,11 @@
     },
     "45": {
         "hashes": {
-            "aarch64-darwin": "d080c3b05a01bd16137f2c12ab9ebf083c577757fe846844ba325bafa8e8bdf4",
-            "aarch64-linux": "3da04c450fa682e3b80961e92a918a1c2a1a10796527a7e63dec7b8e466b6334",
-            "headers": "00xi69gfpgiwg9x10gnbv07fzbvzw6vjmyi124w092cng8pwgr8n",
-            "x86_64-linux": "e1d077c7a087d7e344350ea0c5cd2b7dc5af3d9bf7979474f38e0fc1a560b875"
+            "aarch64-darwin": "00d345b061064de7e6e2c02bec7ffa1adb7ef488fe4b673bd8ad3e059a182245",
+            "aarch64-linux": "f2bd21b4167dbf0d27968347127afa6703161fdb513b1f3c61da5de9289cac0a",
+            "headers": "0bqdidg02wayc9h7v34g426ba7f3h12q7dbmcavkg897yq4rdggr",
+            "x86_64-linux": "36b44cd0c3d355ee74557bea2353e4539f96e1a09733a52a052bd093134a6142"
         },
-        "version": "45.4.1"
+        "version": "45.5.0"
     }
 }
