From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/67] claude-code-bin: 2.1.89 -> 2.1.90
Date: Wed, 06 May 2026 07:41:19 +0000
Message-ID: <517170.patch.fdbaa22db4e6@nixpkgs.nixlore.dev>
In-Reply-To: <517170@nixpkgs.nixlore.dev>
References: <517170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517170/commits/fdbaa22db4e61cd8a7f4148b6b51a169aa2c7e81
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md
(cherry picked from commit 26904e575789cb5ac6b1319c803921c5189b8b4f)
---
 pkgs/by-name/cl/claude-code-bin/manifest.json | 36 +++++++++----------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code-bin/manifest.json b/pkgs/by-name/cl/claude-code-bin/manifest.json
index d7849a206338..2d800a3ac4f6 100644
--- a/pkgs/by-name/cl/claude-code-bin/manifest.json
+++ b/pkgs/by-name/cl/claude-code-bin/manifest.json
@@ -1,46 +1,46 @@
 {
-  "version": "2.1.89",
-  "buildDate": "2026-03-31T23:01:10Z",
+  "version": "2.1.90",
+  "buildDate": "2026-04-01T22:59:02Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude",
-      "checksum": "f903a5e53f845b1ac5566296b713193827665f28da16300fdca7539cb0669a7f",
-      "size": 196886384
+      "checksum": "73c1a7570501ca743cd2d7467cb4699103534a2138052a4e6cab53c0e09d79c8",
+      "size": 197828752
     },
     "darwin-x64": {
       "binary": "claude",
-      "checksum": "1322c5eecec8047e9cd7114f7d547ef6a9596563d6bbc7e594167d0f8bc8b406",
-      "size": 198397008
+      "checksum": "9934675063ea4360665b7a43f649c92e6ba5cf93257324af7af1a6b490746395",
+      "size": 199326928
     },
     "linux-arm64": {
       "binary": "claude",
-      "checksum": "428301f56cf0139e6fbfa55e13be3f0f032ac1eb5ddb8849fbc703ee220c1cca",
-      "size": 228657728
+      "checksum": "15d5089ee7d9981faacf5463eabd427a012814d9fc02113883bb23a4f387ad4a",
+      "size": 230165056
     },
     "linux-x64": {
       "binary": "claude",
-      "checksum": "903cb3c96b314d86856632c8702f5cdf971b804d0b19ef87446573bcd1d7df1c",
-      "size": 228473472
+      "checksum": "6074e3959989b2958a9abec60adf7b441a0f6f1c7e66401abff0fe54dad04fd6",
+      "size": 229902976
     },
     "linux-arm64-musl": {
       "binary": "claude",
-      "checksum": "7cb5fd60f3d2366672857077f3bd0f93ab83dffebd8f93c70344afa58bdb91ec",
-      "size": 221776320
+      "checksum": "2508fa1c9c0575cf6fa26f2561ff7f0fd83be5fb4c6f9ec8281dfd5911d44371",
+      "size": 223218112
     },
     "linux-x64-musl": {
       "binary": "claude",
-      "checksum": "60941916f0a5656a5952a0f2f54228f574f8756ea503119f858724ad43c9b28d",
-      "size": 223099328
+      "checksum": "854746d04db11f543ed8d3836b5316366d965e6b6cfa2ac6312e6f7a5c4b5cb1",
+      "size": 224201152
     },
     "win32-x64": {
       "binary": "claude.exe",
-      "checksum": "2e312000b538f11d13f1dfc52d4131996895b9a07bd8897d8f9153635d4ea092",
-      "size": 238557856
+      "checksum": "f6be38fbdcadc373e93f751d1286845f58b032690e32be8f64799380a295a79f",
+      "size": 239622816
     },
     "win32-arm64": {
       "binary": "claude.exe",
-      "checksum": "5f1d597c542aac3a11f557e12c92d0c49220ab77e741014b0599a572d81ca679",
-      "size": 235014304
+      "checksum": "019f7210055cd7a884d13c4e6a0b6caf1a82348ee42950b7b5247a4b0484709c",
+      "size": 236335776
     }
   }
 }
