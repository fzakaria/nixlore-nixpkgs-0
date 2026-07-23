From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/19] electron_41-bin: 41.10.2 -> 41.10.3
Date: Thu, 23 Jul 2026 12:51:00 +0000
Message-ID: <544849.patch.017bc3fdef12@nixpkgs.nixlore.dev>
In-Reply-To: <544849@nixpkgs.nixlore.dev>
References: <544849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544849/commits/017bc3fdef12c78b9d12a5d682db6fe191cedd44
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v41.10.3
- Diff: https://github.com/electron/electron/compare/refs/tags/v41.10.2...v41.10.3
---
 pkgs/development/tools/electron/binary/info.json | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index 6dad941d89f5..cebf8160f62d 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -21,13 +21,13 @@
     },
     "41": {
         "hashes": {
-            "aarch64-darwin": "913bd9a200042ebba65db9dfe4ade747eeea3fb4ea79a2554e641f456cc6026e",
-            "aarch64-linux": "d896fd92da4ac86c9da37e563fde07891fafeedf2be0da69ee29eb211906be3d",
-            "armv7l-linux": "847aa8d7f674b076bb54a70f1b68141e027147913df88fb2d88611a7cd509f71",
-            "headers": "0vblyi2i2ck6dhpm25xkafjmzb59s8d70kdhq2f65rhk73vls671",
-            "x86_64-linux": "f6308c1a0a33329d1baa8dcf510595057a2a5c34af94c9d16c6f35fd5b099be5"
+            "aarch64-darwin": "8961cdb57c95c073ff4770bc9309953832f447575f1a91127010f7b4870884b3",
+            "aarch64-linux": "1c18f4e9a67a6b5affb33596d8c886f35063e0439cbef79a6fc7037d147d1bbb",
+            "armv7l-linux": "1f1d6a5aab2f23be9485a90b4ad11d9a22d251fc1c913897d7d0f8359c918123",
+            "headers": "1y047hd1yhm4iv8rng1q89fd3x4ry07lfljcbdd5vjfzcnqmgmmr",
+            "x86_64-linux": "333c08c551387056966838a9f55cb10cf8203e68ca99e83982ce53ddd40383e9"
         },
-        "version": "41.10.2"
+        "version": "41.10.3"
     },
     "42": {
         "hashes": {
