From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] factorio-experimental: 2.1.26 -> 2.1.27
Date: Tue, 08 Dec 2026 15:42:44 +0000
Message-ID: <599386.patch.69539e559b93@nixpkgs.nixlore.dev>
In-Reply-To: <599386@nixpkgs.nixlore.dev>
References: <599386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599386/commits/69539e559b9349c85959492def7d0dbb05d3d199
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9e8522a8b8c466989acf52ed00df450a082a76e2)
---
 pkgs/by-name/fa/factorio/versions.json | 76 +++++++++++++-------------
 1 file changed, 38 insertions(+), 38 deletions(-)

diff --git a/pkgs/by-name/fa/factorio/versions.json b/pkgs/by-name/fa/factorio/versions.json
index 2e46bb47a6eb..32184c4153ca 100644
--- a/pkgs/by-name/fa/factorio/versions.json
+++ b/pkgs/by-name/fa/factorio/versions.json
@@ -3,15 +3,15 @@
     "alpha": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio_linux-arm64_2.1.26.tar.xz",
-          "factorio_linux-arm64_2.1.26.tar.xz"
+          "factorio_linux-arm64_2.1.27.tar.xz",
+          "factorio_linux-arm64_2.1.27.tar.xz"
         ],
-        "name": "factorio_alpha_arm64-2.1.26.tar.xz",
+        "name": "factorio_alpha_arm64-2.1.27.tar.xz",
         "needsAuth": true,
-        "sha256": "b434b84309056f9dc1ff475e5c55901575e344de94000ae860eb0f3b919747d0",
+        "sha256": "17824fc60af0a9cee6a54101832f5687d478685d805e5b6f260e007c551f4cf8",
         "tarDirectory": "arm64",
-        "url": "https://factorio.com/get-download/2.1.26/alpha/linux-arm64",
-        "version": "2.1.26"
+        "url": "https://factorio.com/get-download/2.1.27/alpha/linux-arm64",
+        "version": "2.1.27"
       },
       "stable": {
         "candidateHashFilenames": [
@@ -55,15 +55,15 @@
     "expansion": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-space-age_linux-arm64_2.1.26.tar.xz",
-          "factorio-space-age_linux-arm64_2.1.26.tar.xz"
+          "factorio-space-age_linux-arm64_2.1.27.tar.xz",
+          "factorio-space-age_linux-arm64_2.1.27.tar.xz"
         ],
-        "name": "factorio_expansion_arm64-2.1.26.tar.xz",
+        "name": "factorio_expansion_arm64-2.1.27.tar.xz",
         "needsAuth": true,
-        "sha256": "07c8fec77050446783f4e8a105794df541b64ec5f0595ff66d7c5f91385e5ee5",
+        "sha256": "49b5cbea840af0a37ab0ceff11af3edb7d380c6b0d69ec31457810cad42862d4",
         "tarDirectory": "arm64",
-        "url": "https://factorio.com/get-download/2.1.26/expansion/linux-arm64",
-        "version": "2.1.26"
+        "url": "https://factorio.com/get-download/2.1.27/expansion/linux-arm64",
+        "version": "2.1.27"
       },
       "stable": {
         "candidateHashFilenames": [
@@ -81,16 +81,16 @@
     "headless": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-headless_linux-arm64_2.1.26.tar.xz",
-          "factorio-headless_linux-arm64_2.1.26.tar.xz",
-          "factorio_headless_arm64_2.1.26.tar.xz"
+          "factorio-headless_linux-arm64_2.1.27.tar.xz",
+          "factorio-headless_linux-arm64_2.1.27.tar.xz",
+          "factorio_headless_arm64_2.1.27.tar.xz"
         ],
-        "name": "factorio_headless_arm64-2.1.26.tar.xz",
+        "name": "factorio_headless_arm64-2.1.27.tar.xz",
         "needsAuth": false,
-        "sha256": "c5cc631384a37de569d17761717b0d6c59f00d13da170db326e0d732b0f9410b",
+        "sha256": "a37203fa3457e262955803d97fa97c6e7a8defe3f1fff8f1f7908209c4461104",
         "tarDirectory": "arm64",
-        "url": "https://factorio.com/get-download/2.1.26/headless/linux-arm64",
-        "version": "2.1.26"
+        "url": "https://factorio.com/get-download/2.1.27/headless/linux-arm64",
+        "version": "2.1.27"
       },
       "stable": {
         "candidateHashFilenames": [
@@ -111,15 +111,15 @@
     "alpha": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio_linux64_2.1.26.tar.xz",
-          "factorio_linux_2.1.26.tar.xz"
+          "factorio_linux64_2.1.27.tar.xz",
+          "factorio_linux_2.1.27.tar.xz"
         ],
-        "name": "factorio_alpha_x64-2.1.26.tar.xz",
+        "name": "factorio_alpha_x64-2.1.27.tar.xz",
         "needsAuth": true,
-        "sha256": "03119a3415651e0017c74b58c04776937b71c69b7e388b4d5219a32163c212b3",
+        "sha256": "72bbc11f08e84424e37444b8f6038693a69f24d28488c93a1ffd8d5f4e17ae44",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.1.26/alpha/linux64",
-        "version": "2.1.26"
+        "url": "https://factorio.com/get-download/2.1.27/alpha/linux64",
+        "version": "2.1.27"
       },
       "stable": {
         "candidateHashFilenames": [
@@ -163,15 +163,15 @@
     "expansion": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-space-age_linux64_2.1.26.tar.xz",
-          "factorio-space-age_linux_2.1.26.tar.xz"
+          "factorio-space-age_linux64_2.1.27.tar.xz",
+          "factorio-space-age_linux_2.1.27.tar.xz"
         ],
-        "name": "factorio_expansion_x64-2.1.26.tar.xz",
+        "name": "factorio_expansion_x64-2.1.27.tar.xz",
         "needsAuth": true,
-        "sha256": "0b9e57dc08b475d58a8806c3d47b213de8d08fdd62c244e77138a24f91bdf285",
+        "sha256": "81502a9662677a8442caecf0bdcbe3b2670d93c0e4a8e91694bece4b76523105",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.1.26/expansion/linux64",
-        "version": "2.1.26"
+        "url": "https://factorio.com/get-download/2.1.27/expansion/linux64",
+        "version": "2.1.27"
       },
       "stable": {
         "candidateHashFilenames": [
@@ -189,16 +189,16 @@
     "headless": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-headless_linux64_2.1.26.tar.xz",
-          "factorio-headless_linux_2.1.26.tar.xz",
-          "factorio_headless_x64_2.1.26.tar.xz"
+          "factorio-headless_linux64_2.1.27.tar.xz",
+          "factorio-headless_linux_2.1.27.tar.xz",
+          "factorio_headless_x64_2.1.27.tar.xz"
         ],
-        "name": "factorio_headless_x64-2.1.26.tar.xz",
+        "name": "factorio_headless_x64-2.1.27.tar.xz",
         "needsAuth": false,
-        "sha256": "28f23a8eba5308a99b7c089307aa14a620ffdb575b6fe9fffbb36e071600795b",
+        "sha256": "a7e7741c623100edb9978887aa0c4d8512e7aeddfe7dd8f7373c2955bb5672af",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.1.26/headless/linux64",
-        "version": "2.1.26"
+        "url": "https://factorio.com/get-download/2.1.27/headless/linux64",
+        "version": "2.1.27"
       },
       "stable": {
         "candidateHashFilenames": [
