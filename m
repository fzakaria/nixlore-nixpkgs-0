From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/pinned.json: update
Date: Sun, 18 Oct 2026 15:21:29 +0000
Message-ID: <575636.patch.c21680ac7880@nixpkgs.nixlore.dev>
In-Reply-To: <575636@nixpkgs.nixlore.dev>
References: <575636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575636/commits/c21680ac78806cb4eaac503de27f0b1c7e6675ab
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[nixpkgs-26.05-darwin] Changes:
-    revision: 7486293a941f7b0ec123f0c431517027f705f60f
+    revision: 42966a9c76f2cdb95b108c9fac939a27b0b8f2c5
-    url: https://github.com/NixOS/nixpkgs/archive/7486293a941f7b0ec123f0c431517027f705f60f.tar.gz
+    url: https://github.com/NixOS/nixpkgs/archive/42966a9c76f2cdb95b108c9fac939a27b0b8f2c5.tar.gz
-    hash: sha256-WQhNWIW3PPijuZexyl5Zf0tJuQ7sKt5C9WPXVO4pMuM=
+    hash: sha256-c+NgsnPFEfvGOLxJEQkxkpOESw7mPjnh/H9qDVEWFkQ=
[nixpkgs] Changes:
-    revision: 7d5589bbf421c7b6f4185371abe3c465b1b557e9
+    revision: f20cd90e28fe0403873f473b29e42662cd86e8c4
-    url: https://github.com/NixOS/nixpkgs/archive/7d5589bbf421c7b6f4185371abe3c465b1b557e9.tar.gz
+    url: https://github.com/NixOS/nixpkgs/archive/f20cd90e28fe0403873f473b29e42662cd86e8c4.tar.gz
-    hash: sha256-8emM5Z42GzMSLLvjJt7UkX1j2k2TKXQIS7FnPTfeHno=
+    hash: sha256-EjZqHKObBfIOeHZnMRVV87HB3pPq/WBkmRJWyFxmZu8=

(cherry picked from commit cb04b71eeb90e35e6f11dd817588753a606921b0)
---
 ci/pinned.json | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/ci/pinned.json b/ci/pinned.json
index a30aff6f92f8..0a61aab546b4 100644
--- a/ci/pinned.json
+++ b/ci/pinned.json
@@ -9,9 +9,9 @@
       },
       "branch": "nixpkgs-unstable",
       "submodules": false,
-      "revision": "7d5589bbf421c7b6f4185371abe3c465b1b557e9",
-      "url": "https://github.com/NixOS/nixpkgs/archive/7d5589bbf421c7b6f4185371abe3c465b1b557e9.tar.gz",
-      "hash": "sha256-8emM5Z42GzMSLLvjJt7UkX1j2k2TKXQIS7FnPTfeHno="
+      "revision": "f20cd90e28fe0403873f473b29e42662cd86e8c4",
+      "url": "https://github.com/NixOS/nixpkgs/archive/f20cd90e28fe0403873f473b29e42662cd86e8c4.tar.gz",
+      "hash": "sha256-EjZqHKObBfIOeHZnMRVV87HB3pPq/WBkmRJWyFxmZu8="
     },
     "nixpkgs-26.05-darwin": {
       "type": "Git",
@@ -22,9 +22,9 @@
       },
       "branch": "nixpkgs-26.05-darwin",
       "submodules": false,
-      "revision": "7486293a941f7b0ec123f0c431517027f705f60f",
-      "url": "https://github.com/NixOS/nixpkgs/archive/7486293a941f7b0ec123f0c431517027f705f60f.tar.gz",
-      "hash": "sha256-WQhNWIW3PPijuZexyl5Zf0tJuQ7sKt5C9WPXVO4pMuM="
+      "revision": "42966a9c76f2cdb95b108c9fac939a27b0b8f2c5",
+      "url": "https://github.com/NixOS/nixpkgs/archive/42966a9c76f2cdb95b108c9fac939a27b0b8f2c5.tar.gz",
+      "hash": "sha256-c+NgsnPFEfvGOLxJEQkxkpOESw7mPjnh/H9qDVEWFkQ="
     }
   },
   "version": 8
