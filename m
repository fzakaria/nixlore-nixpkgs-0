From: "ulic-youthlic" <ulic.youthlic@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] factorio-{,{demo,headless,space-age}-}experimental: 2.1.22 -> 2.1.23
Date: Wed, 21 Oct 2026 04:34:45 +0000
Message-ID: <576679.patch.0267168c6d6f@nixpkgs.nixlore.dev>
In-Reply-To: <576679@nixpkgs.nixlore.dev>
References: <576679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576679/commits/0267168c6d6faf830e33de8b823cbf7f8aadf81a
X-GitHub-Login: ulic-youthlic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/factorio/versions.json | 102 ++++++++++++-------------
 1 file changed, 51 insertions(+), 51 deletions(-)

diff --git a/pkgs/by-name/fa/factorio/versions.json b/pkgs/by-name/fa/factorio/versions.json
index 67b8d40b18a9..64d7c2c51506 100644
--- a/pkgs/by-name/fa/factorio/versions.json
+++ b/pkgs/by-name/fa/factorio/versions.json
@@ -3,58 +3,58 @@
     "alpha": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio_linux-arm64_2.1.22.tar.xz",
-          "factorio_linux-arm64_2.1.22.tar.xz"
+          "factorio_linux-arm64_2.1.23.tar.xz",
+          "factorio_linux-arm64_2.1.23.tar.xz"
         ],
-        "name": "factorio_alpha_arm64-2.1.22.tar.xz",
+        "name": "factorio_alpha_arm64-2.1.23.tar.xz",
         "needsAuth": true,
-        "sha256": "5d6ff79eb190a29d4fb78b86d50fa28e099feffbc8b394c3d4f515a886ab5bf1",
+        "sha256": "c49989f77e2cf5bd53c5b501f3024440e0a8d507ee88aa03feb2365502b58112",
         "tarDirectory": "arm64",
-        "url": "https://factorio.com/get-download/2.1.22/alpha/linux-arm64",
-        "version": "2.1.22"
+        "url": "https://factorio.com/get-download/2.1.23/alpha/linux-arm64",
+        "version": "2.1.23"
       }
     },
     "demo": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-demo_linux-arm64_2.1.22.tar.xz",
-          "factorio-demo_linux-arm64_2.1.22.tar.xz"
+          "factorio-demo_linux-arm64_2.1.23.tar.xz",
+          "factorio-demo_linux-arm64_2.1.23.tar.xz"
         ],
-        "name": "factorio_demo_arm64-2.1.22.tar.xz",
+        "name": "factorio_demo_arm64-2.1.23.tar.xz",
         "needsAuth": false,
-        "sha256": "e3f0c92f0a23bc89118e2ff97ad5fc4937e2df5383a928c7bf69a480e1b89745",
+        "sha256": "c98da594e45a97f6e3f6257e3d3b4dff76074a7e7963c2d9383f57bb39249c3a",
         "tarDirectory": "arm64",
-        "url": "https://factorio.com/get-download/2.1.22/demo/linux-arm64",
-        "version": "2.1.22"
+        "url": "https://factorio.com/get-download/2.1.23/demo/linux-arm64",
+        "version": "2.1.23"
       }
     },
     "expansion": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-space-age_linux-arm64_2.1.22.tar.xz",
-          "factorio-space-age_linux-arm64_2.1.22.tar.xz"
+          "factorio-space-age_linux-arm64_2.1.23.tar.xz",
+          "factorio-space-age_linux-arm64_2.1.23.tar.xz"
         ],
-        "name": "factorio_expansion_arm64-2.1.22.tar.xz",
+        "name": "factorio_expansion_arm64-2.1.23.tar.xz",
         "needsAuth": true,
-        "sha256": "47ce7c8d72f20b3265522bdb9ae31485dcb5097c25d1e8e13097d7f63824ea94",
+        "sha256": "1bcf981cd4db5fbc45858e11d50c9303648c1319f56ababd2ceee47bbd4a9ba8",
         "tarDirectory": "arm64",
-        "url": "https://factorio.com/get-download/2.1.22/expansion/linux-arm64",
-        "version": "2.1.22"
+        "url": "https://factorio.com/get-download/2.1.23/expansion/linux-arm64",
+        "version": "2.1.23"
       }
     },
     "headless": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-headless_linux-arm64_2.1.22.tar.xz",
-          "factorio-headless_linux-arm64_2.1.22.tar.xz",
-          "factorio_headless_arm64_2.1.22.tar.xz"
+          "factorio-headless_linux-arm64_2.1.23.tar.xz",
+          "factorio-headless_linux-arm64_2.1.23.tar.xz",
+          "factorio_headless_arm64_2.1.23.tar.xz"
         ],
-        "name": "factorio_headless_arm64-2.1.22.tar.xz",
+        "name": "factorio_headless_arm64-2.1.23.tar.xz",
         "needsAuth": false,
-        "sha256": "98142951e553a5a7b00bd49c3a15608165f502c9116c2868a672e485dca10b00",
+        "sha256": "bf130c30eedbacc0d52ff7c4ef3c9a40c25159736cf5f934d2ef3857ed0c251a",
         "tarDirectory": "arm64",
-        "url": "https://factorio.com/get-download/2.1.22/headless/linux-arm64",
-        "version": "2.1.22"
+        "url": "https://factorio.com/get-download/2.1.23/headless/linux-arm64",
+        "version": "2.1.23"
       }
     }
   },
@@ -62,15 +62,15 @@
     "alpha": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio_linux64_2.1.22.tar.xz",
-          "factorio_linux_2.1.22.tar.xz"
+          "factorio_linux64_2.1.23.tar.xz",
+          "factorio_linux_2.1.23.tar.xz"
         ],
-        "name": "factorio_alpha_x64-2.1.22.tar.xz",
+        "name": "factorio_alpha_x64-2.1.23.tar.xz",
         "needsAuth": true,
-        "sha256": "2241fde5b8a5e3ccee712dd4336f571f4efcfc1bf72dc73acb27203a6838c13d",
+        "sha256": "d49505f6c5ac7ea3a1bac80a9bce2d6926bbd580db42733596413451192a5e18",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.1.22/alpha/linux64",
-        "version": "2.1.22"
+        "url": "https://factorio.com/get-download/2.1.23/alpha/linux64",
+        "version": "2.1.23"
       },
       "stable": {
         "candidateHashFilenames": [
@@ -88,15 +88,15 @@
     "demo": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-demo_linux64_2.1.22.tar.xz",
-          "factorio-demo_linux_2.1.22.tar.xz"
+          "factorio-demo_linux64_2.1.23.tar.xz",
+          "factorio-demo_linux_2.1.23.tar.xz"
         ],
-        "name": "factorio_demo_x64-2.1.22.tar.xz",
+        "name": "factorio_demo_x64-2.1.23.tar.xz",
         "needsAuth": false,
-        "sha256": "a7dfd5e20f2d5bd2e56a4cf8f99169c9e123a8a870995e70a98756ad5acbe81d",
+        "sha256": "66e1e4bcc892b97b145fb57f20952329a884764848fc261aad6ffa89604e5f22",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.1.22/demo/linux64",
-        "version": "2.1.22"
+        "url": "https://factorio.com/get-download/2.1.23/demo/linux64",
+        "version": "2.1.23"
       },
       "stable": {
         "candidateHashFilenames": [
@@ -114,15 +114,15 @@
     "expansion": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-space-age_linux64_2.1.22.tar.xz",
-          "factorio-space-age_linux_2.1.22.tar.xz"
+          "factorio-space-age_linux64_2.1.23.tar.xz",
+          "factorio-space-age_linux_2.1.23.tar.xz"
         ],
-        "name": "factorio_expansion_x64-2.1.22.tar.xz",
+        "name": "factorio_expansion_x64-2.1.23.tar.xz",
         "needsAuth": true,
-        "sha256": "e916f96f04d61842033e05f3510dbbe38697371fefeba1405978acd639739d73",
+        "sha256": "158cc3888e00d833a8ff402b045067fa3adbbd0b7b2b46a195f3ff901b79279b",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.1.22/expansion/linux64",
-        "version": "2.1.22"
+        "url": "https://factorio.com/get-download/2.1.23/expansion/linux64",
+        "version": "2.1.23"
       },
       "stable": {
         "candidateHashFilenames": [
@@ -140,16 +140,16 @@
     "headless": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-headless_linux64_2.1.22.tar.xz",
-          "factorio-headless_linux_2.1.22.tar.xz",
-          "factorio_headless_x64_2.1.22.tar.xz"
+          "factorio-headless_linux64_2.1.23.tar.xz",
+          "factorio-headless_linux_2.1.23.tar.xz",
+          "factorio_headless_x64_2.1.23.tar.xz"
         ],
-        "name": "factorio_headless_x64-2.1.22.tar.xz",
+        "name": "factorio_headless_x64-2.1.23.tar.xz",
         "needsAuth": false,
-        "sha256": "b0e30171c695cd55df360a1d519d330d6f4a1701be47667ffd052660e99d4595",
+        "sha256": "4633250f7747676279fb210a1717ba34caed6b9890c951fb3e469eefe43c46b9",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.1.22/headless/linux64",
-        "version": "2.1.22"
+        "url": "https://factorio.com/get-download/2.1.23/headless/linux64",
+        "version": "2.1.23"
       },
       "stable": {
         "candidateHashFilenames": [
@@ -166,4 +166,4 @@
       }
     }
   }
-}
\ No newline at end of file
+}
