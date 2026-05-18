From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/31] electron-chromedriver_40: 40.9.2 -> 40.9.3
Date: Mon, 18 May 2026 14:15:26 +0000
Message-ID: <521597.patch.4e4668c33d21@nixpkgs.nixlore.dev>
In-Reply-To: <521597@nixpkgs.nixlore.dev>
References: <521597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521597/commits/4e4668c33d211961708ca1f32d181a24a10ca5fc
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v40.9.3
- Diff: https://github.com/electron/electron/compare/refs/tags/v40.9.2...v40.9.3

(cherry picked from commit 78dd01087a11762a41e6fddfa42aabcf4ae2cee6)
---
 .../tools/electron/chromedriver/info.json          | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index e3656c2b8721..9ea941ce91e2 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -34,14 +34,14 @@
     },
     "40": {
         "hashes": {
-            "aarch64-darwin": "ceb0feda64be263d6bfa0173c25959315e127d8f5bcd6d6189b1bcef5b356528",
-            "aarch64-linux": "8c488eb7691bbaa8c5c9868db92339f768a739ac2de127561df2f45bcdc09107",
-            "armv7l-linux": "a3115eb15d6bc34b9fca833b8e573ed967aa5fe11e2b37ceec6ba6a2d3eb28e4",
-            "headers": "0j9mqglwcp1rgcwm33qhlb4bydfjmy1si5f9z42kh7y6diz3361p",
-            "x86_64-darwin": "525a0bb96790542274f6cbd13d5fba81e4f5a6e7f6f488e351eb64ae7fcd391a",
-            "x86_64-linux": "3704387a4f3073d2dfa03c6cfce7dca6d78f3ee0b7f600f9eb3eeacf54c18432"
+            "aarch64-darwin": "28ca9db3ddabf80d5bc413c8ffa624255748c6e60e7c50d094a1e5d4f2d20e9c",
+            "aarch64-linux": "4e98c3e2eed87a60aacc28a583507f51ebfffd373be6e74e21afa191da7e18bc",
+            "armv7l-linux": "706c334d3844d7944cd96a92d7db81d639caf7c53407a87565528e26d46c2ead",
+            "headers": "0133jya39pg40s3x4r3ijyvx2lyvbkp70bfi49zpiwlqvna628i4",
+            "x86_64-darwin": "eae91cae26fff687aa615b124728d64706e1d305be88594911e216631cdcc58b",
+            "x86_64-linux": "885d4b3675040fbf39d142a65280b2e8c07e78480b3e8393565dcd2689fb23ee"
         },
-        "version": "40.9.2"
+        "version": "40.9.3"
     },
     "41": {
         "hashes": {
