From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/67] claude-code-bin: 2.1.104 -> 2.1.107
Date: Wed, 06 May 2026 07:41:32 +0000
Message-ID: <517170.patch.40c22445addd@nixpkgs.nixlore.dev>
In-Reply-To: <517170@nixpkgs.nixlore.dev>
References: <517170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517170/commits/40c22445addd37620b42eed79771ad117169d20b
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 36906f45e006a4078a4a3458875c1f7e933e382a)
---
 pkgs/by-name/cl/claude-code-bin/manifest.json | 36 +++++++++----------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code-bin/manifest.json b/pkgs/by-name/cl/claude-code-bin/manifest.json
index b58aa36f3e26..c581c99d0178 100644
--- a/pkgs/by-name/cl/claude-code-bin/manifest.json
+++ b/pkgs/by-name/cl/claude-code-bin/manifest.json
@@ -1,46 +1,46 @@
 {
-  "version": "2.1.104",
-  "buildDate": "2026-04-12T01:53:39Z",
+  "version": "2.1.107",
+  "buildDate": "2026-04-14T04:25:18Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude",
-      "checksum": "185aabd6d16dacb01a6dd41fc8d8ae5ea78ac8a6a3683caa05b759c47b24de60",
-      "size": 201461744
+      "checksum": "af95a2929cea1ac50feb32ac76bcaa9bf4791fdd25c3186ad7b514da0788deaf",
+      "size": 202518512
     },
     "darwin-x64": {
       "binary": "claude",
-      "checksum": "f1ad0ee6ff3401aceb922cf85ccaf6672a8b894ced23d63ca149d918c01a471d",
-      "size": 202959872
+      "checksum": "cdfae1d314063e17f7a6fbc153bd9f4f6727e565517b5b9453635acf87f028bb",
+      "size": 204016640
     },
     "linux-arm64": {
       "binary": "claude",
-      "checksum": "f0a79ec304334503a563c6d4618b0ea1fcbbe477a047dd3955e2078a3c5559c1",
-      "size": 233835072
+      "checksum": "b3f1d3acde0a247c67a93638208911dd2f676743d16cb3f9bd3987ffb3498a00",
+      "size": 234883648
     },
     "linux-x64": {
       "binary": "claude",
-      "checksum": "f5fe84d4b8a5a322b83a8ae63ac117adb143d2a9a0bfd73a201a5201d6423869",
-      "size": 233523840
+      "checksum": "8abe3909c55b3afafa8939d28c2cc2fcf73ba9424a46b4f435bbadda7e0eb00d",
+      "size": 234576512
     },
     "linux-arm64-musl": {
       "binary": "claude",
-      "checksum": "86010c0217add5c852cf6af9db4dceaf582a3a327b1d6a4b5cd040583fcbc7ce",
-      "size": 226888128
+      "checksum": "2827a84aa631859be0d3a100f97b9549879bb5098bf311caff4f8ed72c282035",
+      "size": 227936704
     },
     "linux-x64-musl": {
       "binary": "claude",
-      "checksum": "c31bb2fb8133a5f3281f496bbf3188a6e7ab685d6fa83d90ab7779c8db7a937b",
-      "size": 227838400
+      "checksum": "2a47436fae6444bedbbf2f34ba3cae11244761bd61c10bcf568078bec4c2caa0",
+      "size": 228891072
     },
     "win32-x64": {
       "binary": "claude.exe",
-      "checksum": "dd575768c8815d26a7771e4648ddc1100cb9f284d761e3c081d9e4b69b3a96a7",
-      "size": 243137184
+      "checksum": "d8cddb8c37da11a5a68e1cbde922b472974e93b459d1e4270be6d5856592685f",
+      "size": 244154016
     },
     "win32-arm64": {
       "binary": "claude.exe",
-      "checksum": "395469d75b80a3b1c3dadbb7ca5c93adaf8732c5fc96f1f1ca0b6a3548909141",
-      "size": 239837344
+      "checksum": "ffa590ddd68e10803c6ea708a1a28ecd24dbe2e24c6a245d286f2d266589ae79",
+      "size": 240854688
     }
   }
 }
