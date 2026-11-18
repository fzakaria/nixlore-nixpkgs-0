From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] electron-chromedriver_43: 43.8.10 -> 43.8.11
Date: Wed, 18 Nov 2026 14:44:38 +0000
Message-ID: <589942.patch.510a8f9de644@nixpkgs.nixlore.dev>
In-Reply-To: <589942@nixpkgs.nixlore.dev>
References: <589942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589942/commits/510a8f9de644fbb05755120369920375e416e378
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.8.11
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.8.10...v43.8.11
---
 .../tools/electron/chromedriver/info.json            | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index 2bd01de60675..1a16cd07d5e2 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -41,13 +41,13 @@
     },
     "43": {
         "hashes": {
-            "aarch64-darwin": "ac95e0d8d86f5a98b362abc17dc1a9b37d39e11d1772bb21ec9fc2b5641601ab",
-            "aarch64-linux": "fa8dcf2e6d54cb3926215862946842c2688ddfa7231792e90462235c72dfc6eb",
-            "armv7l-linux": "f93419a9ceb593e9be236510ccdcf2c92e488fa17785445d2cc60db98523a470",
-            "headers": "0m4gw17aspgqls6b62421s5wsmq2h88rgh4dxs2zvzygqdk3j2p9",
-            "x86_64-linux": "25813d870eb621472985af40c131ae1cef66e103795e3f4e948942d27014b1d5"
+            "aarch64-darwin": "5ec92a16e8c50c0e70e34cbad32ae0f7d7ea9fc910a73ff99ac89ad44df97e81",
+            "aarch64-linux": "bcb7be36988f28bfa13065f29b12fe8ebf61266c48a1dd97e245e0c31ed42071",
+            "armv7l-linux": "43f41d5e95d436cc5589e4bedffd4d97bab61e9feb31ec941b59c08cc034f09d",
+            "headers": "0l9b3mbr75y5vk6sr6czir26qz3vh2avrhjhmqxqrwfbifvvd16a",
+            "x86_64-linux": "80068011119353809803aa4d2121fe689ec92053f2a03430116b0302bbc18c29"
         },
-        "version": "43.8.10"
+        "version": "43.8.11"
     },
     "44": {
         "hashes": {
