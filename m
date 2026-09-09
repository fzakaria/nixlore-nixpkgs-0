From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] electron-chromedriver_43: 43.5.1 -> 43.6.0
Date: Wed, 09 Sep 2026 12:52:23 +0000
Message-ID: <561596.patch.0984e0c494e1@nixpkgs.nixlore.dev>
In-Reply-To: <561596@nixpkgs.nixlore.dev>
References: <561596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561596/commits/0984e0c494e1e5249e16165dc90ea7c46e9541e7
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.6.0
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.5.1...v43.6.0
---
 .../tools/electron/chromedriver/info.json            | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index 42fbb887ec13..92c920e88846 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -41,13 +41,13 @@
     },
     "43": {
         "hashes": {
-            "aarch64-darwin": "01eeb928cd9789fd0c9e138c4287d327806b45c7408188a7767327eaff4e08ad",
-            "aarch64-linux": "691305033a9812314c5cb75cd3a21113fac7334af7b0eb47b9e7df5cdd94183c",
-            "armv7l-linux": "72bd1a046b7009dd78a523ded55dc7349c2b984b1e601b4bcd5198e3edcc2f4b",
-            "headers": "00zs0r975cwv87xf9j67zyqy2cl1fc559mjind4isz44g8w97ms8",
-            "x86_64-linux": "662e9ecc009ea8143a944162e4ab06484aedf9e19cc1582743a3e70f9d5b65e6"
+            "aarch64-darwin": "b3117435ab234ba667ef94cf067abe9a3e0801858bf8f73e4e55e047168f9789",
+            "aarch64-linux": "1f2a73c9093a0ff2fe7fc88af940c7b93995e6f592fadbe3b2fcb524f311b081",
+            "armv7l-linux": "f930411e9c33954cc5ce299286464a145e7338099c3ee6f644bf88230d737d42",
+            "headers": "1lfm4byj4yw6va7mkj34q1qwdha8x88ns3c605jl0x4k1kfm3xpd",
+            "x86_64-linux": "2c5a54f26c6d18f9b4585a39195c5b371326094ecb0b788102b64d370ee7e342"
         },
-        "version": "43.5.1"
+        "version": "43.6.0"
     },
     "44": {
         "hashes": {
