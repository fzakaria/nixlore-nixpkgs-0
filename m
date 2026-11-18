From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] electron-chromedriver_45: 45.3.2 -> 45.3.4
Date: Wed, 18 Nov 2026 09:36:14 +0000
Message-ID: <589849.patch.9151b197ac58@nixpkgs.nixlore.dev>
In-Reply-To: <589849@nixpkgs.nixlore.dev>
References: <589849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589849/commits/9151b197ac580f2e3342a4191a7b337f881cb6eb
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v45.3.4
- Diff: https://github.com/electron/electron/compare/refs/tags/v45.3.2...v45.3.4
---
 pkgs/development/tools/electron/chromedriver/info.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index dd47faa363c9..f3dfa1c48307 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -60,11 +60,11 @@
     },
     "45": {
         "hashes": {
-            "aarch64-darwin": "2f0f07b848442993ba253c4b5b93f71dc10b3e90e6ff96d658c360326af7e8c9",
-            "aarch64-linux": "8a44b6229fb9e7237acf27bab6e0e829e7eba693cd643bb7de52e0c253e1d539",
-            "headers": "033ky9v4nws1w2c9icyxabvpaf86h5gig3vzcxhr87bbmsagv1wl",
-            "x86_64-linux": "6de1692e76f04b69cb1f18b2cb17afb7fc9b3a374c3772727d48a591d55c0ce6"
+            "aarch64-darwin": "b31198ffad6db412682423599b3cb5aae0b49ae8d4abac839a45c83cc6185fa7",
+            "aarch64-linux": "f0f1b9f113d41bdc0ab768a575817cc6a02e52af1f90a81b77983301a693afb5",
+            "headers": "00xi69gfpgiwg9x10gnbv07fzbvzw6vjmyi124w092cng8pwgr8n",
+            "x86_64-linux": "9ca3c480980a10d090d3b81cb46e786c67e26ac7da2ac22d652c25b0694fc016"
         },
-        "version": "45.3.2"
+        "version": "45.3.4"
     }
 }
