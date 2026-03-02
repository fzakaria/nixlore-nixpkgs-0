From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] claude-code-bin: 2.1.59 -> 2.1.63
Date: Mon, 02 Mar 2026 07:05:58 +0000
Message-ID: <495723.patch.a190785689e6@nixpkgs.nixlore.dev>
In-Reply-To: <495723@nixpkgs.nixlore.dev>
References: <495723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495723/commits/a190785689e60ef99bc4efc6642390ff94d38aad
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md
---
 pkgs/by-name/cl/claude-code-bin/manifest.json | 36 +++++++++----------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code-bin/manifest.json b/pkgs/by-name/cl/claude-code-bin/manifest.json
index 468877e95b2b..b01ed8d4d2e4 100644
--- a/pkgs/by-name/cl/claude-code-bin/manifest.json
+++ b/pkgs/by-name/cl/claude-code-bin/manifest.json
@@ -1,46 +1,46 @@
 {
-  "version": "2.1.59",
-  "buildDate": "2026-02-25T23:40:08Z",
+  "version": "2.1.63",
+  "buildDate": "2026-02-28T02:45:20Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude",
-      "checksum": "ef70dae6ed08b5538f6d157a8c8591f72c262fb8e570c94711bad3ae4ee44afa",
-      "size": 187104656
+      "checksum": "2e8667322e0bd104087df2a8857f176acc75d7091aa02828825dfeb4a5708531",
+      "size": 192342080
     },
     "darwin-x64": {
       "binary": "claude",
-      "checksum": "b3b69beae466ac1b7659bf5710ec1d5e7b20c848418cc701019462e0923ff0e0",
-      "size": 192258768
+      "checksum": "07842d6521f59bc68979d833ef33cbc1b985b9f5e09fa8975efe039989666aa9",
+      "size": 197930512
     },
     "linux-arm64": {
       "binary": "claude",
-      "checksum": "78b0ea5a64793149f550ad3ddcfcbc7147128a600243839f703fb5b6a2194859",
-      "size": 224884646
+      "checksum": "1fec8c8369606b4a6c00af963354b7d48aee793ed5db378fe4cf280149f3190a",
+      "size": 232296426
     },
     "linux-x64": {
       "binary": "claude",
-      "checksum": "7a4a653982b07e0a8157f8d3b2c2f8e442520ab07b2fa2e692ba054dbba210c9",
-      "size": 227880817
+      "checksum": "734447e461bb92f0ffd5f683bb6216c35a3c16e8dd84be8d150b43605d39b0d1",
+      "size": 235265181
     },
     "linux-arm64-musl": {
       "binary": "claude",
-      "checksum": "4f16635c098b8302d5eaf83fe726c3582e00d91cf56a37d18d0c91efbcac6cd9",
-      "size": 217281606
+      "checksum": "324d682cf2ddc38a6d917c2cf1cebcf95fbdf3dea84d00708919fa94645b9290",
+      "size": 223158250
     },
     "linux-x64-musl": {
       "binary": "claude",
-      "checksum": "3adaebe59f10524bd9d19ebb3d090c3207b67143c0f40ec1cfc544409f8ded60",
-      "size": 219578057
+      "checksum": "5e82a8456f14206d6d791c5570d9af304750d0cc5759c6b36b7e91a00af66ea4",
+      "size": 225832597
     },
     "win32-x64": {
       "binary": "claude.exe",
-      "checksum": "6dfdfa45ce01928317abb6c3774e0c533952c471002e468dd254022acd39e268",
-      "size": 236043424
+      "checksum": "d7e63e94966b716fa1c073c56d7ce67554505eadea9ccb254eb513027403a026",
+      "size": 242356384
     },
     "win32-arm64": {
       "binary": "claude.exe",
-      "checksum": "aadd9629f391a76e23bab6d06f8a6fe38f01137831012c96356cac178820e960",
-      "size": 228253856
+      "checksum": "ad5759b5be7afc4d15fa20949310e64ac8827fa569043e4f2add2f7236ff8880",
+      "size": 234081440
     }
   }
 }
