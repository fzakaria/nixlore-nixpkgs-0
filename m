From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/56] claude-code-bin: 2.1.20 -> 2.1.21
Date: Mon, 23 Mar 2026 07:33:24 +0000
Message-ID: <502458.patch.ad391840ca2e@nixpkgs.nixlore.dev>
In-Reply-To: <502458@nixpkgs.nixlore.dev>
References: <502458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502458/commits/ad391840ca2ef12fa78019e037a857d90d3f1dcc
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 85c42ae539dca6a9b3c908e7e6bcc0a5a66838ee)
---
 pkgs/by-name/cl/claude-code-bin/manifest.json | 32 +++++++++----------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code-bin/manifest.json b/pkgs/by-name/cl/claude-code-bin/manifest.json
index ce6494a756e8..7edfca54ea37 100644
--- a/pkgs/by-name/cl/claude-code-bin/manifest.json
+++ b/pkgs/by-name/cl/claude-code-bin/manifest.json
@@ -1,34 +1,34 @@
 {
-  "version": "2.1.20",
-  "buildDate": "2026-01-27T00:41:34Z",
+  "version": "2.1.21",
+  "buildDate": "2026-01-28T01:39:36Z",
   "platforms": {
     "darwin-arm64": {
-      "checksum": "c5703596ed854ae8e5775cf38de5d71d8a56ecfe3f36904812870e9e34178c8c",
-      "size": 181661168
+      "checksum": "e8265d8719f131ab8f2863e66ce69cc829c4f55387ae2286e45d4a06b802c6fd",
+      "size": 181892336
     },
     "darwin-x64": {
-      "checksum": "0d38292770c88bd9b13b0684afb0d2dc0028a1437d0c09be3449d2b3d369b045",
-      "size": 187958208
+      "checksum": "1824c9a01e0266bef1c0da880503e49db08823cf7eb6a54fef2a385028c2bb05",
+      "size": 188189376
     },
     "linux-arm64": {
-      "checksum": "eb8801c7a4a8501b21c235f36674f17328e65e796cf8a6196b3bf9a23ae16f99",
-      "size": 216047898
+      "checksum": "e043ed95e4df4282a9adb34eb51ee14d59a53f2feeeb19884a6b4edeccbe7f3a",
+      "size": 216288068
     },
     "linux-x64": {
-      "checksum": "f9d3698f5378a486db2d4eea5c80f95c2ceb410fbcea9ffc5703b5aac9574fcc",
-      "size": 223852550
+      "checksum": "35fcccfced2e8669dc4aacf2bb76fab9816bcc5fc566e66b5ae42f4e7b4474b1",
+      "size": 224093184
     },
     "linux-arm64-musl": {
-      "checksum": "2a7d24d2b85068c5aca6c014dd5f3f94bd8d55803a06f0d39eea776ab3282d76",
-      "size": 211311930
+      "checksum": "5e453c59b3c8fea4e6848e0972ab093e8eda4711e2be20b68dd4ebaea12db4e1",
+      "size": 211552100
     },
     "linux-x64-musl": {
-      "checksum": "0b392cc1c268f0e48ceedee384535451013f69887a61e23f989e3b743373796a",
-      "size": 216541126
+      "checksum": "afa929dbccd23f746b01821699b1985eb7cc35018d0a8e9bbab678764ea58fb7",
+      "size": 216781760
     },
     "win32-x64": {
-      "checksum": "12e88d78570b6e979f5cf290652dc45ca8b9327f43bb27e275f87146190bef05",
-      "size": 233703072
+      "checksum": "325abe8bb0b907c008e229085815c938037864411ced6c553dbb52e0be587efe",
+      "size": 233936544
     }
   }
 }
