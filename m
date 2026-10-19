From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] electron-chromedriver_44: 44.9.0 -> 44.9.1
Date: Mon, 19 Oct 2026 14:40:35 +0000
Message-ID: <576022.patch.40f690c3b935@nixpkgs.nixlore.dev>
In-Reply-To: <576022@nixpkgs.nixlore.dev>
References: <576022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576022/commits/40f690c3b9356b920ca95190b1b5330aa4aa87b2
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v44.9.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v44.9.0...v44.9.1
---
 pkgs/development/tools/electron/chromedriver/info.json | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index 51df527e7825..26a4adb9c993 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -51,11 +51,11 @@
     },
     "44": {
         "hashes": {
-            "aarch64-darwin": "6b2384ad6d0d1f9f3a2962a9cfe098b162b7823b55808775c6260c0691b102e9",
-            "aarch64-linux": "33b7a5d66f8778397e40a27b4c5827517746641a099c5619f72e356df91c11ce",
+            "aarch64-darwin": "3b928b2851ad1ee21bf72401b3a161e826389408985c7256324781dad33b54cf",
+            "aarch64-linux": "e4ea521e6bce3ad75b19a34410be77ef6cca64238e95cc33569140f479f19610",
             "headers": "0q32b3nnz6m4a58fbgrqb5riqz9kg1d58hkhfhq5nfs2fs2y9x13",
-            "x86_64-linux": "2e6b7e406543c3929d39f703fe11f9d03af2f4283e1ceb67bffe323f0d9fbe92"
+            "x86_64-linux": "7c5c922b537706112fc12c89eba41212ca59a7b44660102f2819139ed09f1c6e"
         },
-        "version": "44.9.0"
+        "version": "44.9.1"
     }
 }
