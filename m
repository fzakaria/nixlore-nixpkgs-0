From: "Chandler Swift" <chandler@chandlerswift.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_factorio-experimental:_2.1.25_=E2=86=92_2.1.26?=
Date: Thu, 03 Dec 2026 21:46:37 +0000
Message-ID: <597224.patch.409c4aa6bf43@nixpkgs.nixlore.dev>
In-Reply-To: <597224@nixpkgs.nixlore.dev>
References: <597224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597224/commits/409c4aa6bf438ece8b8478efe6a7883a19ad0231
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e1a5edc4529a6da0ce05acbd9cd836d603b4fa27)
---
 pkgs/by-name/fa/factorio/versions.json | 76 +++++++++++++-------------
 1 file changed, 38 insertions(+), 38 deletions(-)

diff --git a/pkgs/by-name/fa/factorio/versions.json b/pkgs/by-name/fa/factorio/versions.json
index eb9189be50f2..2e46bb47a6eb 100644
--- a/pkgs/by-name/fa/factorio/versions.json
+++ b/pkgs/by-name/fa/factorio/versions.json
@@ -3,15 +3,15 @@
     "alpha": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio_linux-arm64_2.1.25.tar.xz",
-          "factorio_linux-arm64_2.1.25.tar.xz"
+          "factorio_linux-arm64_2.1.26.tar.xz",
+          "factorio_linux-arm64_2.1.26.tar.xz"
         ],
-        "name": "factorio_alpha_arm64-2.1.25.tar.xz",
+        "name": "factorio_alpha_arm64-2.1.26.tar.xz",
         "needsAuth": true,
-        "sha256": "e85a2962e444e5b75bc21352c6a0ebce9a3a6fa520ecf0690af60ba96f03aec7",
+        "sha256": "b434b84309056f9dc1ff475e5c55901575e344de94000ae860eb0f3b919747d0",
         "tarDirectory": "arm64",
-        "url": "https://factorio.com/get-download/2.1.25/alpha/linux-arm64",
-        "version": "2.1.25"
+        "url": "https://factorio.com/get-download/2.1.26/alpha/linux-arm64",
+        "version": "2.1.26"
       },
       "stable": {
         "candidateHashFilenames": [
@@ -55,15 +55,15 @@
     "expansion": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-space-age_linux-arm64_2.1.25.tar.xz",
-          "factorio-space-age_linux-arm64_2.1.25.tar.xz"
+          "factorio-space-age_linux-arm64_2.1.26.tar.xz",
+          "factorio-space-age_linux-arm64_2.1.26.tar.xz"
         ],
-        "name": "factorio_expansion_arm64-2.1.25.tar.xz",
+        "name": "factorio_expansion_arm64-2.1.26.tar.xz",
         "needsAuth": true,
-        "sha256": "ee2de5baa823276a645f37b701741a49baca1a391679b31429e46e5f6b2d0dc9",
+        "sha256": "07c8fec77050446783f4e8a105794df541b64ec5f0595ff66d7c5f91385e5ee5",
         "tarDirectory": "arm64",
-        "url": "https://factorio.com/get-download/2.1.25/expansion/linux-arm64",
-        "version": "2.1.25"
+        "url": "https://factorio.com/get-download/2.1.26/expansion/linux-arm64",
+        "version": "2.1.26"
       },
       "stable": {
         "candidateHashFilenames": [
@@ -81,16 +81,16 @@
     "headless": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-headless_linux-arm64_2.1.25.tar.xz",
-          "factorio-headless_linux-arm64_2.1.25.tar.xz",
-          "factorio_headless_arm64_2.1.25.tar.xz"
+          "factorio-headless_linux-arm64_2.1.26.tar.xz",
+          "factorio-headless_linux-arm64_2.1.26.tar.xz",
+          "factorio_headless_arm64_2.1.26.tar.xz"
         ],
-        "name": "factorio_headless_arm64-2.1.25.tar.xz",
+        "name": "factorio_headless_arm64-2.1.26.tar.xz",
         "needsAuth": false,
-        "sha256": "c10ab4008043713b6e37097850c69ff675acac7ab965e87d768ce46d0c1753fd",
+        "sha256": "c5cc631384a37de569d17761717b0d6c59f00d13da170db326e0d732b0f9410b",
         "tarDirectory": "arm64",
-        "url": "https://factorio.com/get-download/2.1.25/headless/linux-arm64",
-        "version": "2.1.25"
+        "url": "https://factorio.com/get-download/2.1.26/headless/linux-arm64",
+        "version": "2.1.26"
       },
       "stable": {
         "candidateHashFilenames": [
@@ -111,15 +111,15 @@
     "alpha": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio_linux64_2.1.25.tar.xz",
-          "factorio_linux_2.1.25.tar.xz"
+          "factorio_linux64_2.1.26.tar.xz",
+          "factorio_linux_2.1.26.tar.xz"
         ],
-        "name": "factorio_alpha_x64-2.1.25.tar.xz",
+        "name": "factorio_alpha_x64-2.1.26.tar.xz",
         "needsAuth": true,
-        "sha256": "09d57c7b59c4d02b537e5ab5d50e68baa6c7bfb74f31bde99179da7b40b1ba27",
+        "sha256": "03119a3415651e0017c74b58c04776937b71c69b7e388b4d5219a32163c212b3",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.1.25/alpha/linux64",
-        "version": "2.1.25"
+        "url": "https://factorio.com/get-download/2.1.26/alpha/linux64",
+        "version": "2.1.26"
       },
       "stable": {
         "candidateHashFilenames": [
@@ -163,15 +163,15 @@
     "expansion": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-space-age_linux64_2.1.25.tar.xz",
-          "factorio-space-age_linux_2.1.25.tar.xz"
+          "factorio-space-age_linux64_2.1.26.tar.xz",
+          "factorio-space-age_linux_2.1.26.tar.xz"
         ],
-        "name": "factorio_expansion_x64-2.1.25.tar.xz",
+        "name": "factorio_expansion_x64-2.1.26.tar.xz",
         "needsAuth": true,
-        "sha256": "63993da262512778302d60a0ef336e79e257be55198bdc132b6d39f8097a7190",
+        "sha256": "0b9e57dc08b475d58a8806c3d47b213de8d08fdd62c244e77138a24f91bdf285",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.1.25/expansion/linux64",
-        "version": "2.1.25"
+        "url": "https://factorio.com/get-download/2.1.26/expansion/linux64",
+        "version": "2.1.26"
       },
       "stable": {
         "candidateHashFilenames": [
@@ -189,16 +189,16 @@
     "headless": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-headless_linux64_2.1.25.tar.xz",
-          "factorio-headless_linux_2.1.25.tar.xz",
-          "factorio_headless_x64_2.1.25.tar.xz"
+          "factorio-headless_linux64_2.1.26.tar.xz",
+          "factorio-headless_linux_2.1.26.tar.xz",
+          "factorio_headless_x64_2.1.26.tar.xz"
         ],
-        "name": "factorio_headless_x64-2.1.25.tar.xz",
+        "name": "factorio_headless_x64-2.1.26.tar.xz",
         "needsAuth": false,
-        "sha256": "78da2f5aa99e9e0af7586d6bf82c04aae91165d53036720dabb26e855688f3ae",
+        "sha256": "28f23a8eba5308a99b7c089307aa14a620ffdb575b6fe9fffbb36e071600795b",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.1.25/headless/linux64",
-        "version": "2.1.25"
+        "url": "https://factorio.com/get-download/2.1.26/headless/linux64",
+        "version": "2.1.26"
       },
       "stable": {
         "candidateHashFilenames": [
