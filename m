From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/43] electron-chromedriver_43: 43.6.0 -> 43.7.0
Date: Mon, 14 Sep 2026 14:35:10 +0000
Message-ID: <563238.patch.a27471b7fc3c@nixpkgs.nixlore.dev>
In-Reply-To: <563238@nixpkgs.nixlore.dev>
References: <563238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563238/commits/a27471b7fc3cd5271c568811b7e7ba91ae90a5a6
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.7.0
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.6.0...v43.7.0
---
 .../tools/electron/chromedriver/info.json            | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index d19298d7fea8..b9e87c118fbe 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -41,13 +41,13 @@
     },
     "43": {
         "hashes": {
-            "aarch64-darwin": "b3117435ab234ba667ef94cf067abe9a3e0801858bf8f73e4e55e047168f9789",
-            "aarch64-linux": "1f2a73c9093a0ff2fe7fc88af940c7b93995e6f592fadbe3b2fcb524f311b081",
-            "armv7l-linux": "f930411e9c33954cc5ce299286464a145e7338099c3ee6f644bf88230d737d42",
-            "headers": "1lfm4byj4yw6va7mkj34q1qwdha8x88ns3c605jl0x4k1kfm3xpd",
-            "x86_64-linux": "2c5a54f26c6d18f9b4585a39195c5b371326094ecb0b788102b64d370ee7e342"
+            "aarch64-darwin": "48e213476b6aef95f85f93772f4bbad1bfc333af463ffaed46e3fa94faf05af0",
+            "aarch64-linux": "f53e98ebfe1ccde4ee8be890cf7f5ab3c2ac898bcb58a2c68da200bdee7e14eb",
+            "armv7l-linux": "9ca6485046b669a54717e43c270c68d81728d6e9117e1475c12bb801f6803b11",
+            "headers": "1dfdkm72jbxylql74i8z5lznw3zlhq2kc1qizlwvjhx16l9v46kk",
+            "x86_64-linux": "bd59b5650b974a77301ffdfd58ba53548f5d2f2f8092fc7c793282349f845e3e"
         },
-        "version": "43.6.0"
+        "version": "43.7.0"
     },
     "44": {
         "hashes": {
