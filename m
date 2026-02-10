From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] claude-code-bin: 2.1.37 -> 2.1.38
Date: Tue, 10 Feb 2026 09:33:38 +0000
Message-ID: <489014.patch.d923f9ddbe7d@nixpkgs.nixlore.dev>
In-Reply-To: <489014@nixpkgs.nixlore.dev>
References: <489014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489014/commits/d923f9ddbe7da8a4c83978375cacd2beeea8d5e2
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md
---
 pkgs/by-name/cl/claude-code-bin/manifest.json | 32 +++++++++----------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code-bin/manifest.json b/pkgs/by-name/cl/claude-code-bin/manifest.json
index 8232b3c85e95..c686c1c88ad0 100644
--- a/pkgs/by-name/cl/claude-code-bin/manifest.json
+++ b/pkgs/by-name/cl/claude-code-bin/manifest.json
@@ -1,41 +1,41 @@
 {
-  "version": "2.1.37",
-  "buildDate": "2026-02-07T18:40:47Z",
+  "version": "2.1.38",
+  "buildDate": "2026-02-10T00:07:36Z",
   "platforms": {
     "darwin-arm64": {
       "binary": "claude",
-      "checksum": "00ed10afb7a562440773de31284568ce9c33385d79d3a912a12af262aefd130e",
-      "size": 181423280
+      "checksum": "7326b0d32f9ad8637a2ab97fdb4e853777cffac4d63aa59108441774795be8d0",
+      "size": 182694704
     },
     "darwin-x64": {
       "binary": "claude",
-      "checksum": "5ad9639bf34affa47066fb98f2d7ad7b0f236009744d309077b194d896fc011d",
-      "size": 186482592
+      "checksum": "ca9444df6eb891a799d22c666d6053faaf21fcf4cba20b48f681791f084e6250",
+      "size": 187754016
     },
     "linux-arm64": {
       "binary": "claude",
-      "checksum": "d725cc73060f400a7ac03a769969397daec9d411dbd5b1c7bb1fa60427bf657e",
-      "size": 218584946
+      "checksum": "e9d514102f84b8858d50c98bab21393a2d96ac489543b72beff0e58fd609192a",
+      "size": 219856769
     },
     "linux-x64": {
       "binary": "claude",
-      "checksum": "f967a4d06e16a32436b6329e2dbed459a9fa4d34f07635a1fb271b74f706c91f",
-      "size": 221426063
+      "checksum": "7858f90922bf63d33857b63e054e08a6fca194073953d88d50d621f9cbae0069",
+      "size": 222697790
     },
     "linux-arm64-musl": {
       "binary": "claude",
-      "checksum": "8b1852e9922ecb67a6eef467d5d8f4408d58d71e51c785e155cd0c8efe417754",
-      "size": 211768338
+      "checksum": "cc3d1f67112be8b7279c82af117d37fdbf86baa308c8fbcd4174364bc6a3a891",
+      "size": 213040161
     },
     "linux-x64-musl": {
       "binary": "claude",
-      "checksum": "df4f2a657f4e5c21b1907d7fb10a36622aced68d5ac4c94e709862298d1e2aac",
-      "size": 213926119
+      "checksum": "e5ff82382a14360ec0be7707b6683d5cd35510f7affafee0c55c7708387db358",
+      "size": 215197846
     },
     "win32-x64": {
       "binary": "claude.exe",
-      "checksum": "8a54bdc2c7d60e84b92f5aeedb9b66791006cfff992415e58e15a6df52842859",
-      "size": 231153824
+      "checksum": "b1571fef988b68af5290812b9c57dbc21742e0d35326e70668a7100f5bc82885",
+      "size": 232369312
     }
   }
 }
