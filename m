From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/19] electron_41-bin: 41.9.1 -> 41.10.2
Date: Thu, 23 Jul 2026 12:50:51 +0000
Message-ID: <544849.patch.2bf695d80472@nixpkgs.nixlore.dev>
In-Reply-To: <544849@nixpkgs.nixlore.dev>
References: <544849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544849/commits/2bf695d804728fd30b2001e63a5f9ff9aef7bd48
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v41.10.2
- Diff: https://github.com/electron/electron/compare/refs/tags/v41.9.1...v41.10.2
---
 pkgs/development/tools/electron/binary/info.json | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index 597dd1f89a94..7a80028269de 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -21,13 +21,13 @@
     },
     "41": {
         "hashes": {
-            "aarch64-darwin": "7d61175263f7aef8957b05966808ca58d3f0db86ba5a59aafc780ddd340135f6",
-            "aarch64-linux": "a77dc2804fda466e704907befa6facd8e7c9d0342db319c742ebb58ebe99a9c5",
-            "armv7l-linux": "b7ff0470b1efc424b96b81ecc3e7f353551bd1694bfbc75b307f319133f26258",
-            "headers": "115rlwjj5yyn4ic9acih1q5x29k5q7fz8q82c0ab7prfi01f9y6h",
-            "x86_64-linux": "4b8eca04c7f96828e297d8b3b4d303727db9123ae69b86c6041418651b6c227f"
+            "aarch64-darwin": "913bd9a200042ebba65db9dfe4ade747eeea3fb4ea79a2554e641f456cc6026e",
+            "aarch64-linux": "d896fd92da4ac86c9da37e563fde07891fafeedf2be0da69ee29eb211906be3d",
+            "armv7l-linux": "847aa8d7f674b076bb54a70f1b68141e027147913df88fb2d88611a7cd509f71",
+            "headers": "0vblyi2i2ck6dhpm25xkafjmzb59s8d70kdhq2f65rhk73vls671",
+            "x86_64-linux": "f6308c1a0a33329d1baa8dcf510595057a2a5c34af94c9d16c6f35fd5b099be5"
         },
-        "version": "41.9.1"
+        "version": "41.10.2"
     },
     "42": {
         "hashes": {
