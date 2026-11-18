From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] electron-chromedriver_43: 43.8.7 -> 43.8.11
Date: Wed, 18 Nov 2026 14:21:48 +0000
Message-ID: <589934.patch.ad460d300037@nixpkgs.nixlore.dev>
In-Reply-To: <589934@nixpkgs.nixlore.dev>
References: <589934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589934/commits/ad460d300037fa21e9ad2806a085f53e73d581e0
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.8.11
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.8.7...v43.8.11
---
 .../tools/electron/chromedriver/info.json          | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index 044de0b03e6e..cc363e24f829 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -56,14 +56,14 @@
     },
     "43": {
         "hashes": {
-            "aarch64-darwin": "23609fcd0adf12b6e496b30d318c1ca7e24b8c5ecebc5309f1910e2bd658b148",
-            "aarch64-linux": "e5a1ee853c7903b0b7dbfe1e25d0af5d8cf9f24e1c6b9fa5c006b3d3f6842425",
-            "armv7l-linux": "82020fd76a4ca530d8f576aafdbbd5adf7946717263d788b28d67f06b1b5daeb",
-            "headers": "1sw96vz2y7n1kzazh0228j1pz0z8jhk24yp1m1ls6lwxjcixiwvi",
-            "x86_64-darwin": "237db0babc978adc1426f1765c8652c1e59df9c25f6dfa8aa53c4d22673b2643",
-            "x86_64-linux": "6470f7532e45f6cfdc1b8f18cb29c780585d6791cad4b21161b3c8d37c75d74a"
+            "aarch64-darwin": "5ec92a16e8c50c0e70e34cbad32ae0f7d7ea9fc910a73ff99ac89ad44df97e81",
+            "aarch64-linux": "bcb7be36988f28bfa13065f29b12fe8ebf61266c48a1dd97e245e0c31ed42071",
+            "armv7l-linux": "43f41d5e95d436cc5589e4bedffd4d97bab61e9feb31ec941b59c08cc034f09d",
+            "headers": "0l9b3mbr75y5vk6sr6czir26qz3vh2avrhjhmqxqrwfbifvvd16a",
+            "x86_64-darwin": "5f3518520cd1d33a5f6b26245616824227719f7422925e86e5e6ae4d2c14d3f5",
+            "x86_64-linux": "80068011119353809803aa4d2121fe689ec92053f2a03430116b0302bbc18c29"
         },
-        "version": "43.8.7"
+        "version": "43.8.11"
     },
     "44": {
         "hashes": {
