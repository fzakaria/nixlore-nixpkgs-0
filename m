From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/18] electron-chromedriver_43: 43.8.7 -> 43.8.9
Date: Thu, 12 Nov 2026 11:36:36 +0000
Message-ID: <587148.patch.626f5e828dae@nixpkgs.nixlore.dev>
In-Reply-To: <587148@nixpkgs.nixlore.dev>
References: <587148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587148/commits/626f5e828dae668257a37ab204ac85227fd5f457
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.8.9
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.8.7...v43.8.9
---
 .../tools/electron/chromedriver/info.json            | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index c687e1bf885e..c8279036fd4e 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -41,13 +41,13 @@
     },
     "43": {
         "hashes": {
-            "aarch64-darwin": "23609fcd0adf12b6e496b30d318c1ca7e24b8c5ecebc5309f1910e2bd658b148",
-            "aarch64-linux": "e5a1ee853c7903b0b7dbfe1e25d0af5d8cf9f24e1c6b9fa5c006b3d3f6842425",
-            "armv7l-linux": "82020fd76a4ca530d8f576aafdbbd5adf7946717263d788b28d67f06b1b5daeb",
-            "headers": "1sw96vz2y7n1kzazh0228j1pz0z8jhk24yp1m1ls6lwxjcixiwvi",
-            "x86_64-linux": "6470f7532e45f6cfdc1b8f18cb29c780585d6791cad4b21161b3c8d37c75d74a"
+            "aarch64-darwin": "eda574fc543584c6d50a547516b11c749ddcfb795baf75838ec1a8ad402b2bdf",
+            "aarch64-linux": "d95b1c7638f975816bcfbfa6b5c1e03404f27cfe57b55d1eb29123d4a5b27c8d",
+            "armv7l-linux": "c5cffbe51a1b80f1c34a4b690a7fec7539dc749bd19886bf397ffdf37e61f5c3",
+            "headers": "0m4gw17aspgqls6b62421s5wsmq2h88rgh4dxs2zvzygqdk3j2p9",
+            "x86_64-linux": "b8896a16f324f0c373e6c6ae6a3abe17bba52ad3ca81b95824c5fd09c9f19478"
         },
-        "version": "43.8.7"
+        "version": "43.8.9"
     },
     "44": {
         "hashes": {
