From: "Dhawos" <louis.gerard.pro@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] factorio: 2.1.23 -> 2.1.24 (alpha,headless,space-age)
Date: Sat, 31 Oct 2026 23:08:50 +0000
Message-ID: <581572.patch.6adbadfd9efa@nixpkgs.nixlore.dev>
In-Reply-To: <581572@nixpkgs.nixlore.dev>
References: <581572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581572/commits/6adbadfd9efad199104cd9f9c56b1de5912e0ec1
X-GitHub-Login: dhawos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog : https://forums.factorio.com/viewtopic.php?t=136730
---
 pkgs/by-name/fa/factorio/versions.json | 78 +++++++++++++-------------
 1 file changed, 39 insertions(+), 39 deletions(-)

diff --git a/pkgs/by-name/fa/factorio/versions.json b/pkgs/by-name/fa/factorio/versions.json
index 2daa2d8812d7..255188043dd5 100644
--- a/pkgs/by-name/fa/factorio/versions.json
+++ b/pkgs/by-name/fa/factorio/versions.json
@@ -15,15 +15,15 @@
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio_linux-arm64_2.1.23.tar.xz",
-          "factorio_linux-arm64_2.1.23.tar.xz"
+          "factorio_linux-arm64_2.1.24.tar.xz",
+          "factorio_linux-arm64_2.1.24.tar.xz"
         ],
-        "name": "factorio_alpha_arm64-2.1.23.tar.xz",
+        "name": "factorio_alpha_arm64-2.1.24.tar.xz",
         "needsAuth": true,
-        "sha256": "c49989f77e2cf5bd53c5b501f3024440e0a8d507ee88aa03feb2365502b58112",
+        "sha256": "36b9d9dc985c49d9216b365559dc83074558473573f98b6d57f0dee7096f2609",
         "tarDirectory": "arm64",
-        "url": "https://factorio.com/get-download/2.1.23/alpha/linux-arm64",
-        "version": "2.1.23"
+        "url": "https://factorio.com/get-download/2.1.24/alpha/linux-arm64",
+        "version": "2.1.24"
       }
     },
     "demo": {
@@ -67,15 +67,15 @@
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio-space-age_linux-arm64_2.1.23.tar.xz",
-          "factorio-space-age_linux-arm64_2.1.23.tar.xz"
+          "factorio-space-age_linux-arm64_2.1.24.tar.xz",
+          "factorio-space-age_linux-arm64_2.1.24.tar.xz"
         ],
-        "name": "factorio_expansion_arm64-2.1.23.tar.xz",
+        "name": "factorio_expansion_arm64-2.1.24.tar.xz",
         "needsAuth": true,
-        "sha256": "1bcf981cd4db5fbc45858e11d50c9303648c1319f56ababd2ceee47bbd4a9ba8",
+        "sha256": "ea7f491d8616548bb71f6b58d4d254f7cd3582c6dee7c8eb67509e0c69ff6163",
         "tarDirectory": "arm64",
-        "url": "https://factorio.com/get-download/2.1.23/expansion/linux-arm64",
-        "version": "2.1.23"
+        "url": "https://factorio.com/get-download/2.1.24/expansion/linux-arm64",
+        "version": "2.1.24"
       }
     },
     "headless": {
@@ -94,16 +94,16 @@
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio-headless_linux-arm64_2.1.23.tar.xz",
-          "factorio-headless_linux-arm64_2.1.23.tar.xz",
-          "factorio_headless_arm64_2.1.23.tar.xz"
+          "factorio-headless_linux-arm64_2.1.24.tar.xz",
+          "factorio-headless_linux-arm64_2.1.24.tar.xz",
+          "factorio_headless_arm64_2.1.24.tar.xz"
         ],
-        "name": "factorio_headless_arm64-2.1.23.tar.xz",
+        "name": "factorio_headless_arm64-2.1.24.tar.xz",
         "needsAuth": false,
-        "sha256": "bf130c30eedbacc0d52ff7c4ef3c9a40c25159736cf5f934d2ef3857ed0c251a",
+        "sha256": "141bd7aaa199fcf7e223dcaca8877aec1d6deaa9c4ac03b7a8c60ef37b6afb98",
         "tarDirectory": "arm64",
-        "url": "https://factorio.com/get-download/2.1.23/headless/linux-arm64",
-        "version": "2.1.23"
+        "url": "https://factorio.com/get-download/2.1.24/headless/linux-arm64",
+        "version": "2.1.24"
       }
     }
   },
@@ -123,15 +123,15 @@
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio_linux64_2.1.23.tar.xz",
-          "factorio_linux_2.1.23.tar.xz"
+          "factorio_linux64_2.1.24.tar.xz",
+          "factorio_linux_2.1.24.tar.xz"
         ],
-        "name": "factorio_alpha_x64-2.1.23.tar.xz",
+        "name": "factorio_alpha_x64-2.1.24.tar.xz",
         "needsAuth": true,
-        "sha256": "d49505f6c5ac7ea3a1bac80a9bce2d6926bbd580db42733596413451192a5e18",
+        "sha256": "8a2ed610d1fb6c0f424edce727621dd00598f65cc6d2008ee7b7513deb025611",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.1.23/alpha/linux64",
-        "version": "2.1.23"
+        "url": "https://factorio.com/get-download/2.1.24/alpha/linux64",
+        "version": "2.1.24"
       }
     },
     "demo": {
@@ -175,15 +175,15 @@
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio-space-age_linux64_2.1.23.tar.xz",
-          "factorio-space-age_linux_2.1.23.tar.xz"
+          "factorio-space-age_linux64_2.1.24.tar.xz",
+          "factorio-space-age_linux_2.1.24.tar.xz"
         ],
-        "name": "factorio_expansion_x64-2.1.23.tar.xz",
+        "name": "factorio_expansion_x64-2.1.24.tar.xz",
         "needsAuth": true,
-        "sha256": "158cc3888e00d833a8ff402b045067fa3adbbd0b7b2b46a195f3ff901b79279b",
+        "sha256": "ea48adef5fc9367c8c48cedb5d4e19b1e077d596193d5758e47145c6d4b4b7f7",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.1.23/expansion/linux64",
-        "version": "2.1.23"
+        "url": "https://factorio.com/get-download/2.1.24/expansion/linux64",
+        "version": "2.1.24"
       }
     },
     "headless": {
@@ -202,17 +202,17 @@
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio-headless_linux64_2.1.23.tar.xz",
-          "factorio-headless_linux_2.1.23.tar.xz",
-          "factorio_headless_x64_2.1.23.tar.xz"
+          "factorio-headless_linux64_2.1.24.tar.xz",
+          "factorio-headless_linux_2.1.24.tar.xz",
+          "factorio_headless_x64_2.1.24.tar.xz"
         ],
-        "name": "factorio_headless_x64-2.1.23.tar.xz",
+        "name": "factorio_headless_x64-2.1.24.tar.xz",
         "needsAuth": false,
-        "sha256": "4633250f7747676279fb210a1717ba34caed6b9890c951fb3e469eefe43c46b9",
+        "sha256": "c49b66cff90aceff87b30f2973af0df7f51712cb2ee3153e0169d9bed46a964f",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.1.23/headless/linux64",
-        "version": "2.1.23"
+        "url": "https://factorio.com/get-download/2.1.24/headless/linux64",
+        "version": "2.1.24"
       }
     }
   }
-}
\ No newline at end of file
+}
