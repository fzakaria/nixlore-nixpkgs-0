From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] claude-code-bin: 2.1.20 -> 2.1.23
Date: Thu, 29 Jan 2026 07:04:16 +0000
Message-ID: <484977.patch.263d2c13afec@nixpkgs.nixlore.dev>
In-Reply-To: <484977@nixpkgs.nixlore.dev>
References: <484977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484977/commits/263d2c13afec3d91db4c225bf63ae4dcfd632819
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md
---
 pkgs/by-name/cl/claude-code-bin/manifest.json | 32 +++++++++----------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code-bin/manifest.json b/pkgs/by-name/cl/claude-code-bin/manifest.json
index 7edfca54ea37..72bc48251986 100644
--- a/pkgs/by-name/cl/claude-code-bin/manifest.json
+++ b/pkgs/by-name/cl/claude-code-bin/manifest.json
@@ -1,34 +1,34 @@
 {
-  "version": "2.1.21",
-  "buildDate": "2026-01-28T01:39:36Z",
+  "version": "2.1.23",
+  "buildDate": "2026-01-29T00:21:09Z",
   "platforms": {
     "darwin-arm64": {
-      "checksum": "e8265d8719f131ab8f2863e66ce69cc829c4f55387ae2286e45d4a06b802c6fd",
-      "size": 181892336
+      "checksum": "80e39bbc7cbbc7dea101dcf35676a270d5bff25a8a8e29ab038ceb131d8a7b3d",
+      "size": 182288624
     },
     "darwin-x64": {
-      "checksum": "1824c9a01e0266bef1c0da880503e49db08823cf7eb6a54fef2a385028c2bb05",
-      "size": 188189376
+      "checksum": "f22d8b1db63e631bd2a97ba14a0b924d9a8102d06efdc216228a42f93d665bbc",
+      "size": 188585664
     },
     "linux-arm64": {
-      "checksum": "e043ed95e4df4282a9adb34eb51ee14d59a53f2feeeb19884a6b4edeccbe7f3a",
-      "size": 216288068
+      "checksum": "4b45afbb3ea3708ef6ed5038a7cc32054487f1fb577f56e9418b83d163f88f32",
+      "size": 216667612
     },
     "linux-x64": {
-      "checksum": "35fcccfced2e8669dc4aacf2bb76fab9816bcc5fc566e66b5ae42f4e7b4474b1",
-      "size": 224093184
+      "checksum": "eff6d12c8220260b8d6926b35de20daae0db43de236920762c7da4c9d20dc843",
+      "size": 224472904
     },
     "linux-arm64-musl": {
-      "checksum": "5e453c59b3c8fea4e6848e0972ab093e8eda4711e2be20b68dd4ebaea12db4e1",
-      "size": 211552100
+      "checksum": "d7fba642cd4fcd3f2cdbcd220b007df4a2764c8affa44f9b33e030cc9835b3c5",
+      "size": 211931644
     },
     "linux-x64-musl": {
-      "checksum": "afa929dbccd23f746b01821699b1985eb7cc35018d0a8e9bbab678764ea58fb7",
-      "size": 216781760
+      "checksum": "7ea0c609e5092e723481c8a27de4f36fd1a21f7c0eb13c32ec780013b349640f",
+      "size": 217161480
     },
     "win32-x64": {
-      "checksum": "325abe8bb0b907c008e229085815c938037864411ced6c553dbb52e0be587efe",
-      "size": 233936544
+      "checksum": "951d3a834691017241988654032de0c0341741210efbcfa56fb6ea50afdec13a",
+      "size": 234309792
     }
   }
 }
