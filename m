From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/18] electron_43-bin: 43.8.7 -> 43.8.9
Date: Thu, 12 Nov 2026 11:36:35 +0000
Message-ID: <587148.patch.031065c77d89@nixpkgs.nixlore.dev>
In-Reply-To: <587148@nixpkgs.nixlore.dev>
References: <587148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587148/commits/031065c77d89fb8b6e07cbe1638847337df72bff
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.8.9
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.8.7...v43.8.9
---
 pkgs/development/tools/electron/binary/info.json | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index 20ddd77b7e1e..445ea27f9713 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -41,13 +41,13 @@
     },
     "43": {
         "hashes": {
-            "aarch64-darwin": "e09665902c46a648800b998e4271052a7819bd48ad02dc22d8c1452d248bfa09",
-            "aarch64-linux": "896adbfc3e6002ba64e93a80ed59ac0fa7b266a483537ae4fb1cc328c852b61a",
-            "armv7l-linux": "1227cedde8835d6949eb2a460c555a445c92f71cf176e278b83877b5b81d4f24",
-            "headers": "1sw96vz2y7n1kzazh0228j1pz0z8jhk24yp1m1ls6lwxjcixiwvi",
-            "x86_64-linux": "2f8e1a625c4f84bd7a6cbf1c0cb8d37a6ddb45050aab89be1adcbc818a5c1689"
+            "aarch64-darwin": "4009ceb8ede9ca15da8039d1c626496ec4795dca5fa6f2fe64611f6501b881b6",
+            "aarch64-linux": "cb2f091bc51c738388033526d80291bdb49aa1d9dad8dd1cafcf6421f8f6051d",
+            "armv7l-linux": "9ec8b7bb15fa6f148b1e08e874fae9f1de9a25ba610964d73779ff7ce4dd6945",
+            "headers": "0m4gw17aspgqls6b62421s5wsmq2h88rgh4dxs2zvzygqdk3j2p9",
+            "x86_64-linux": "c3ded54175b5e6dee523858a43ff765b679bbbd119d6fc830e827c62b8ddcbe8"
         },
-        "version": "43.8.7"
+        "version": "43.8.9"
     },
     "44": {
         "hashes": {
