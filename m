From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] factorio: 2.1.24 -> 2.1.25
Date: Fri, 27 Nov 2026 17:56:40 +0000
Message-ID: <594279.patch.6d667d35c437@nixpkgs.nixlore.dev>
In-Reply-To: <594279@nixpkgs.nixlore.dev>
References: <594279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594279/commits/6d667d35c43766783b6c32b749c3eb0d3db3dd05
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 94d1eaf71dae20eef41aead36f5cfd30f21fb7f2)
---
 pkgs/by-name/fa/factorio/versions.json | 152 ++++++++++++-------------
 1 file changed, 76 insertions(+), 76 deletions(-)

diff --git a/pkgs/by-name/fa/factorio/versions.json b/pkgs/by-name/fa/factorio/versions.json
index 255188043dd5..eb9189be50f2 100644
--- a/pkgs/by-name/fa/factorio/versions.json
+++ b/pkgs/by-name/fa/factorio/versions.json
@@ -3,27 +3,27 @@
     "alpha": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio_linux-arm64_2.1.24.tar.xz",
-          "factorio_linux-arm64_2.1.24.tar.xz"
+          "factorio_linux-arm64_2.1.25.tar.xz",
+          "factorio_linux-arm64_2.1.25.tar.xz"
         ],
-        "name": "factorio_alpha_arm64-2.1.24.tar.xz",
+        "name": "factorio_alpha_arm64-2.1.25.tar.xz",
         "needsAuth": true,
-        "sha256": "36b9d9dc985c49d9216b365559dc83074558473573f98b6d57f0dee7096f2609",
+        "sha256": "e85a2962e444e5b75bc21352c6a0ebce9a3a6fa520ecf0690af60ba96f03aec7",
         "tarDirectory": "arm64",
-        "url": "https://factorio.com/get-download/2.1.24/alpha/linux-arm64",
-        "version": "2.1.24"
+        "url": "https://factorio.com/get-download/2.1.25/alpha/linux-arm64",
+        "version": "2.1.25"
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio_linux-arm64_2.1.24.tar.xz",
-          "factorio_linux-arm64_2.1.24.tar.xz"
+          "factorio_linux-arm64_2.1.25.tar.xz",
+          "factorio_linux-arm64_2.1.25.tar.xz"
         ],
-        "name": "factorio_alpha_arm64-2.1.24.tar.xz",
+        "name": "factorio_alpha_arm64-2.1.25.tar.xz",
         "needsAuth": true,
-        "sha256": "36b9d9dc985c49d9216b365559dc83074558473573f98b6d57f0dee7096f2609",
+        "sha256": "e85a2962e444e5b75bc21352c6a0ebce9a3a6fa520ecf0690af60ba96f03aec7",
         "tarDirectory": "arm64",
-        "url": "https://factorio.com/get-download/2.1.24/alpha/linux-arm64",
-        "version": "2.1.24"
+        "url": "https://factorio.com/get-download/2.1.25/alpha/linux-arm64",
+        "version": "2.1.25"
       }
     },
     "demo": {
@@ -55,55 +55,55 @@
     "expansion": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-space-age_linux-arm64_2.1.24.tar.xz",
-          "factorio-space-age_linux-arm64_2.1.24.tar.xz"
+          "factorio-space-age_linux-arm64_2.1.25.tar.xz",
+          "factorio-space-age_linux-arm64_2.1.25.tar.xz"
         ],
-        "name": "factorio_expansion_arm64-2.1.24.tar.xz",
+        "name": "factorio_expansion_arm64-2.1.25.tar.xz",
         "needsAuth": true,
-        "sha256": "ea7f491d8616548bb71f6b58d4d254f7cd3582c6dee7c8eb67509e0c69ff6163",
+        "sha256": "ee2de5baa823276a645f37b701741a49baca1a391679b31429e46e5f6b2d0dc9",
         "tarDirectory": "arm64",
-        "url": "https://factorio.com/get-download/2.1.24/expansion/linux-arm64",
-        "version": "2.1.24"
+        "url": "https://factorio.com/get-download/2.1.25/expansion/linux-arm64",
+        "version": "2.1.25"
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio-space-age_linux-arm64_2.1.24.tar.xz",
-          "factorio-space-age_linux-arm64_2.1.24.tar.xz"
+          "factorio-space-age_linux-arm64_2.1.25.tar.xz",
+          "factorio-space-age_linux-arm64_2.1.25.tar.xz"
         ],
-        "name": "factorio_expansion_arm64-2.1.24.tar.xz",
+        "name": "factorio_expansion_arm64-2.1.25.tar.xz",
         "needsAuth": true,
-        "sha256": "ea7f491d8616548bb71f6b58d4d254f7cd3582c6dee7c8eb67509e0c69ff6163",
+        "sha256": "ee2de5baa823276a645f37b701741a49baca1a391679b31429e46e5f6b2d0dc9",
         "tarDirectory": "arm64",
-        "url": "https://factorio.com/get-download/2.1.24/expansion/linux-arm64",
-        "version": "2.1.24"
+        "url": "https://factorio.com/get-download/2.1.25/expansion/linux-arm64",
+        "version": "2.1.25"
       }
     },
     "headless": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-headless_linux-arm64_2.1.24.tar.xz",
-          "factorio-headless_linux-arm64_2.1.24.tar.xz",
-          "factorio_headless_arm64_2.1.24.tar.xz"
+          "factorio-headless_linux-arm64_2.1.25.tar.xz",
+          "factorio-headless_linux-arm64_2.1.25.tar.xz",
+          "factorio_headless_arm64_2.1.25.tar.xz"
         ],
-        "name": "factorio_headless_arm64-2.1.24.tar.xz",
+        "name": "factorio_headless_arm64-2.1.25.tar.xz",
         "needsAuth": false,
-        "sha256": "141bd7aaa199fcf7e223dcaca8877aec1d6deaa9c4ac03b7a8c60ef37b6afb98",
+        "sha256": "c10ab4008043713b6e37097850c69ff675acac7ab965e87d768ce46d0c1753fd",
         "tarDirectory": "arm64",
-        "url": "https://factorio.com/get-download/2.1.24/headless/linux-arm64",
-        "version": "2.1.24"
+        "url": "https://factorio.com/get-download/2.1.25/headless/linux-arm64",
+        "version": "2.1.25"
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio-headless_linux-arm64_2.1.24.tar.xz",
-          "factorio-headless_linux-arm64_2.1.24.tar.xz",
-          "factorio_headless_arm64_2.1.24.tar.xz"
+          "factorio-headless_linux-arm64_2.1.25.tar.xz",
+          "factorio-headless_linux-arm64_2.1.25.tar.xz",
+          "factorio_headless_arm64_2.1.25.tar.xz"
         ],
-        "name": "factorio_headless_arm64-2.1.24.tar.xz",
+        "name": "factorio_headless_arm64-2.1.25.tar.xz",
         "needsAuth": false,
-        "sha256": "141bd7aaa199fcf7e223dcaca8877aec1d6deaa9c4ac03b7a8c60ef37b6afb98",
+        "sha256": "c10ab4008043713b6e37097850c69ff675acac7ab965e87d768ce46d0c1753fd",
         "tarDirectory": "arm64",
-        "url": "https://factorio.com/get-download/2.1.24/headless/linux-arm64",
-        "version": "2.1.24"
+        "url": "https://factorio.com/get-download/2.1.25/headless/linux-arm64",
+        "version": "2.1.25"
       }
     }
   },
@@ -111,27 +111,27 @@
     "alpha": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio_linux64_2.1.24.tar.xz",
-          "factorio_linux_2.1.24.tar.xz"
+          "factorio_linux64_2.1.25.tar.xz",
+          "factorio_linux_2.1.25.tar.xz"
         ],
-        "name": "factorio_alpha_x64-2.1.24.tar.xz",
+        "name": "factorio_alpha_x64-2.1.25.tar.xz",
         "needsAuth": true,
-        "sha256": "8a2ed610d1fb6c0f424edce727621dd00598f65cc6d2008ee7b7513deb025611",
+        "sha256": "09d57c7b59c4d02b537e5ab5d50e68baa6c7bfb74f31bde99179da7b40b1ba27",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.1.24/alpha/linux64",
-        "version": "2.1.24"
+        "url": "https://factorio.com/get-download/2.1.25/alpha/linux64",
+        "version": "2.1.25"
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio_linux64_2.1.24.tar.xz",
-          "factorio_linux_2.1.24.tar.xz"
+          "factorio_linux64_2.1.25.tar.xz",
+          "factorio_linux_2.1.25.tar.xz"
         ],
-        "name": "factorio_alpha_x64-2.1.24.tar.xz",
+        "name": "factorio_alpha_x64-2.1.25.tar.xz",
         "needsAuth": true,
-        "sha256": "8a2ed610d1fb6c0f424edce727621dd00598f65cc6d2008ee7b7513deb025611",
+        "sha256": "09d57c7b59c4d02b537e5ab5d50e68baa6c7bfb74f31bde99179da7b40b1ba27",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.1.24/alpha/linux64",
-        "version": "2.1.24"
+        "url": "https://factorio.com/get-download/2.1.25/alpha/linux64",
+        "version": "2.1.25"
       }
     },
     "demo": {
@@ -163,55 +163,55 @@
     "expansion": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-space-age_linux64_2.1.24.tar.xz",
-          "factorio-space-age_linux_2.1.24.tar.xz"
+          "factorio-space-age_linux64_2.1.25.tar.xz",
+          "factorio-space-age_linux_2.1.25.tar.xz"
         ],
-        "name": "factorio_expansion_x64-2.1.24.tar.xz",
+        "name": "factorio_expansion_x64-2.1.25.tar.xz",
         "needsAuth": true,
-        "sha256": "ea48adef5fc9367c8c48cedb5d4e19b1e077d596193d5758e47145c6d4b4b7f7",
+        "sha256": "63993da262512778302d60a0ef336e79e257be55198bdc132b6d39f8097a7190",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.1.24/expansion/linux64",
-        "version": "2.1.24"
+        "url": "https://factorio.com/get-download/2.1.25/expansion/linux64",
+        "version": "2.1.25"
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio-space-age_linux64_2.1.24.tar.xz",
-          "factorio-space-age_linux_2.1.24.tar.xz"
+          "factorio-space-age_linux64_2.1.25.tar.xz",
+          "factorio-space-age_linux_2.1.25.tar.xz"
         ],
-        "name": "factorio_expansion_x64-2.1.24.tar.xz",
+        "name": "factorio_expansion_x64-2.1.25.tar.xz",
         "needsAuth": true,
-        "sha256": "ea48adef5fc9367c8c48cedb5d4e19b1e077d596193d5758e47145c6d4b4b7f7",
+        "sha256": "63993da262512778302d60a0ef336e79e257be55198bdc132b6d39f8097a7190",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.1.24/expansion/linux64",
-        "version": "2.1.24"
+        "url": "https://factorio.com/get-download/2.1.25/expansion/linux64",
+        "version": "2.1.25"
       }
     },
     "headless": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-headless_linux64_2.1.24.tar.xz",
-          "factorio-headless_linux_2.1.24.tar.xz",
-          "factorio_headless_x64_2.1.24.tar.xz"
+          "factorio-headless_linux64_2.1.25.tar.xz",
+          "factorio-headless_linux_2.1.25.tar.xz",
+          "factorio_headless_x64_2.1.25.tar.xz"
         ],
-        "name": "factorio_headless_x64-2.1.24.tar.xz",
+        "name": "factorio_headless_x64-2.1.25.tar.xz",
         "needsAuth": false,
-        "sha256": "c49b66cff90aceff87b30f2973af0df7f51712cb2ee3153e0169d9bed46a964f",
+        "sha256": "78da2f5aa99e9e0af7586d6bf82c04aae91165d53036720dabb26e855688f3ae",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.1.24/headless/linux64",
-        "version": "2.1.24"
+        "url": "https://factorio.com/get-download/2.1.25/headless/linux64",
+        "version": "2.1.25"
       },
       "stable": {
         "candidateHashFilenames": [
-          "factorio-headless_linux64_2.1.24.tar.xz",
-          "factorio-headless_linux_2.1.24.tar.xz",
-          "factorio_headless_x64_2.1.24.tar.xz"
+          "factorio-headless_linux64_2.1.25.tar.xz",
+          "factorio-headless_linux_2.1.25.tar.xz",
+          "factorio_headless_x64_2.1.25.tar.xz"
         ],
-        "name": "factorio_headless_x64-2.1.24.tar.xz",
+        "name": "factorio_headless_x64-2.1.25.tar.xz",
         "needsAuth": false,
-        "sha256": "c49b66cff90aceff87b30f2973af0df7f51712cb2ee3153e0169d9bed46a964f",
+        "sha256": "78da2f5aa99e9e0af7586d6bf82c04aae91165d53036720dabb26e855688f3ae",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.1.24/headless/linux64",
-        "version": "2.1.24"
+        "url": "https://factorio.com/get-download/2.1.25/headless/linux64",
+        "version": "2.1.25"
       }
     }
   }
