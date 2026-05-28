From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] electron_42-bin: 42.1.0 -> 42.2.0
Date: Thu, 28 May 2026 18:49:55 +0000
Message-ID: <525315.patch.780a0c1f84fc@nixpkgs.nixlore.dev>
In-Reply-To: <525315@nixpkgs.nixlore.dev>
References: <525315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525315/commits/780a0c1f84fc2849630aba88b88f8b3ca2c92002
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v42.2.0
- Diff: https://github.com/electron/electron/compare/refs/tags/v42.1.0...v42.2.0

(cherry picked from commit 17d01dc56f70327c4682b146f76cd96c88d8aef5)
---
 pkgs/development/tools/electron/binary/info.json | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index a619343eac4f..edf0b8411736 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -56,13 +56,13 @@
     },
     "42": {
         "hashes": {
-            "aarch64-darwin": "98d097299eb08094d0df3312b2d6e8677069d8defdab891143628d4f82f46117",
-            "aarch64-linux": "1e700f7f3daef794cc45235e51c1172664aed49a4e7737b8896ddc398bff4d7d",
-            "armv7l-linux": "576a317dda0dc8ea150d5b6f792c3eb0631a5065ec9c100af954d1cabddde93a",
-            "headers": "0r0g3iaji6a7gx51bv2ijq23zpcz8ip8kmfy0x9fxqpm9angvins",
-            "x86_64-darwin": "63b938cbe6696f67f172d8f7cb6c31a58c38853d03d33f047fcba8c628cc700f",
-            "x86_64-linux": "882047343a9e203c6cfc5d39b166ea9e025dd256943e0d3711f86725ad0e3bd9"
+            "aarch64-darwin": "f45f80da0a2d005530b70f6f6b00756dbf875947a21e533041a05b3c4d629f79",
+            "aarch64-linux": "1f2037dbdcb8b1327b855ec15fbe3fb8a7f27786b331d17866e88377a0606ad8",
+            "armv7l-linux": "00de1cc51859a4e064a2178cb29c899feadfabf24d926d8f684c30e6ab9b72a7",
+            "headers": "193c7vyzly6yln4zr0b7v5vlzixl9wz59lfmgwd86h4fc79kj9na",
+            "x86_64-darwin": "cd6a2d4feca84b7e7b2c4a5a13a443fc3c1173e77b05f798deaab2f0f41002a1",
+            "x86_64-linux": "9caeeb15dada37cb3a2d80bf0f5899d175db026a4def11560890bd2f19684909"
         },
-        "version": "42.1.0"
+        "version": "42.2.0"
     }
 }
