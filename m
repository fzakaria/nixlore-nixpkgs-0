From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] electron-chromedriver_45: 45.4.1 -> 45.5.0
Date: Fri, 27 Nov 2026 09:30:35 +0000
Message-ID: <594040.patch.8430cc8aee07@nixpkgs.nixlore.dev>
In-Reply-To: <594040@nixpkgs.nixlore.dev>
References: <594040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594040/commits/8430cc8aee07e69e4e35d6153154f5abcfbd741f
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v45.5.0
- Diff: https://github.com/electron/electron/compare/refs/tags/v45.4.1...v45.5.0
---
 pkgs/development/tools/electron/chromedriver/info.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index b7ceec2c5e5e..cc11188736b5 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -60,11 +60,11 @@
     },
     "45": {
         "hashes": {
-            "aarch64-darwin": "7c228de6adab862187e6c134d5b9da6d887aad3e21c230388ff51cf95c849f0c",
-            "aarch64-linux": "61256e9c154a83232289f2993b85bc279b08080c332f5eeae6da8d6565183c57",
-            "headers": "00xi69gfpgiwg9x10gnbv07fzbvzw6vjmyi124w092cng8pwgr8n",
-            "x86_64-linux": "6d46447609d5ede261ba068ecacca87ed40ae4a8aa6cc50445cd9ea341e260d1"
+            "aarch64-darwin": "d2dda3a9fd0ff99a29f14891492abeb1d7a108c9a88262e2b8f631cad285ce20",
+            "aarch64-linux": "19abc3fda102a6054bbd365534e341980baaf2cf588f60802286e5fd96060c89",
+            "headers": "0bqdidg02wayc9h7v34g426ba7f3h12q7dbmcavkg897yq4rdggr",
+            "x86_64-linux": "25ebc3dbb6adfad7eb96b74db7538182bd6d40b404b764afb85c4c6ed5d6664a"
         },
-        "version": "45.4.1"
+        "version": "45.5.0"
     }
 }
