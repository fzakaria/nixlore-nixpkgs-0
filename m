From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] electron_39-bin: 39.1.2 -> 39.2.0
Date: Mon, 01 Dec 2025 13:44:22 +0000
Message-ID: <466816.patch.cddf032ccdba@nixpkgs.nixlore.dev>
In-Reply-To: <466816@nixpkgs.nixlore.dev>
References: <466816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466816/commits/cddf032ccdba1565febc246b812538e74af63476
X-GitHub-Login: shamil2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v39.2.0
- Diff: https://github.com/electron/electron/compare/refs/tags/v39.1.2...v39.2.0

(cherry picked from commit c0a4604e181bbdfeb83c012ea807b507a51314c2)
---
 pkgs/development/tools/electron/binary/info.json | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index 21b07616ea2c..b4adf13d8ec0 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -67,13 +67,13 @@
     },
     "39": {
         "hashes": {
-            "aarch64-darwin": "0c7c9a957285ec02fd4d716f642e744e1ccde02d5fd1f9563112ac265671f38c",
-            "aarch64-linux": "a8c96d7b358b4286a9f75b7bdd48a32514a88d52c69525b566304c9f6d9bc559",
-            "armv7l-linux": "bc55e430581cc1c06e00fd2d7bd0c3e201c4316a28255290c76614bac3e2550f",
-            "headers": "1vqbmcpg57k0xr3izcy1fhi6c8135dhmbapj0cwbfgrcsd2kg6bf",
-            "x86_64-darwin": "ae5ed2333ec3b00fe9a31f00e206cf33e82ac9a5f490e1713886c9eb8152faf4",
-            "x86_64-linux": "06d68598576b02855cf848081c9b3117a4cb6e7f74b79afabdab0d3ab5810c3d"
+            "aarch64-darwin": "3ecbe543ebc728d813ea21f16cedebd6b7af812d716b0ede37f1227179a66c3e",
+            "aarch64-linux": "da7db0ead43e1f560fc1ade4aa50d773d75a5c5339d995f08db49b6fb7267c23",
+            "armv7l-linux": "87fc8b6903559deab6c2aada4e03dddba06a0071b10ecdc6a116da0baaeb639d",
+            "headers": "0pnmlknafq1d4hmfhpqpxv87sqrr9rkv3kz0r5y016j7yldjibh0",
+            "x86_64-darwin": "721ec50aac1c2c4ce0930b4f14eb4e5b92ce58ac41f965825dc986eb5f511fee",
+            "x86_64-linux": "c1f2f123dee6896ff09e4b3e504dfbfe42356c0e6b41b33fd849aa19fd50253d"
         },
-        "version": "39.1.2"
+        "version": "39.2.0"
     }
 }
