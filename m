From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] electron_45-bin: 45.3.4 -> 45.4.1
Date: Thu, 19 Nov 2026 10:54:29 +0000
Message-ID: <590350.patch.862acb999488@nixpkgs.nixlore.dev>
In-Reply-To: <590350@nixpkgs.nixlore.dev>
References: <590350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590350/commits/862acb99948817a711dc8ef698a49abd61715df9
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v45.4.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v45.3.4...v45.4.1
---
 pkgs/development/tools/electron/binary/info.json | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index ec24ec3d9166..983197beee64 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -60,11 +60,11 @@
     },
     "45": {
         "hashes": {
-            "aarch64-darwin": "f3ac0124c48a6cc3aa9332caca0e913cc478cd3610a378881729ca33452caa72",
-            "aarch64-linux": "619d0431bc7653acb10af4f803538322b8665926daf0938b87e6139ffb004b9d",
+            "aarch64-darwin": "d080c3b05a01bd16137f2c12ab9ebf083c577757fe846844ba325bafa8e8bdf4",
+            "aarch64-linux": "3da04c450fa682e3b80961e92a918a1c2a1a10796527a7e63dec7b8e466b6334",
             "headers": "00xi69gfpgiwg9x10gnbv07fzbvzw6vjmyi124w092cng8pwgr8n",
-            "x86_64-linux": "696689916f56fc12dd3085527351751ff0845c37eda45df420fc0d7aecc841f3"
+            "x86_64-linux": "e1d077c7a087d7e344350ea0c5cd2b7dc5af3d9bf7979474f38e0fc1a560b875"
         },
-        "version": "45.3.4"
+        "version": "45.4.1"
     }
 }
