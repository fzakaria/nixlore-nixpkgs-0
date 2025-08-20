From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] factorio-experimental: 2.0.60 -> 2.0.64
Date: Wed, 20 Aug 2025 22:00:09 +0000
Message-ID: <435411.patch.41ccae213cae@nixpkgs.nixlore.dev>
In-Reply-To: <435411@nixpkgs.nixlore.dev>
References: <435411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435411/commits/41ccae213cae06f9e3255eec772a65651ac221fb
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a95c3ed5933b60f6c187d65a1c7108903574ebb7)
---
 pkgs/by-name/fa/factorio/versions.json | 32 +++++++++++++-------------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/fa/factorio/versions.json b/pkgs/by-name/fa/factorio/versions.json
index cb59bb061465..d4a185011831 100644
--- a/pkgs/by-name/fa/factorio/versions.json
+++ b/pkgs/by-name/fa/factorio/versions.json
@@ -3,14 +3,14 @@
     "alpha": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio_linux_2.0.60.tar.xz"
+          "factorio_linux_2.0.64.tar.xz"
         ],
-        "name": "factorio_alpha_x64-2.0.60.tar.xz",
+        "name": "factorio_alpha_x64-2.0.64.tar.xz",
         "needsAuth": true,
-        "sha256": "d022ee9a9b7376077687232c16a3c809e847dab00e02915ec146fb4b548dd24f",
+        "sha256": "2c9ac3fa4a0c8433960edb8ba74b832e7e883c41ea73dda69b1608d4e967e826",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.60/alpha/linux64",
-        "version": "2.0.60"
+        "url": "https://factorio.com/get-download/2.0.64/alpha/linux64",
+        "version": "2.0.64"
       },
       "stable": {
         "candidateHashFilenames": [
@@ -51,14 +51,14 @@
     "expansion": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-space-age_linux_2.0.60.tar.xz"
+          "factorio-space-age_linux_2.0.64.tar.xz"
         ],
-        "name": "factorio_expansion_x64-2.0.60.tar.xz",
+        "name": "factorio_expansion_x64-2.0.64.tar.xz",
         "needsAuth": true,
-        "sha256": "56a933745f2cf3144bc984031229cb7b8a16eace523fa9288e8eca915e4d8186",
+        "sha256": "e86f813290d636da9a0715f6700d7b3a60998714146417442688599551529683",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.60/expansion/linux64",
-        "version": "2.0.60"
+        "url": "https://factorio.com/get-download/2.0.64/expansion/linux64",
+        "version": "2.0.64"
       },
       "stable": {
         "candidateHashFilenames": [
@@ -75,15 +75,15 @@
     "headless": {
       "experimental": {
         "candidateHashFilenames": [
-          "factorio-headless_linux_2.0.60.tar.xz",
-          "factorio_headless_x64_2.0.60.tar.xz"
+          "factorio-headless_linux_2.0.64.tar.xz",
+          "factorio_headless_x64_2.0.64.tar.xz"
         ],
-        "name": "factorio_headless_x64-2.0.60.tar.xz",
+        "name": "factorio_headless_x64-2.0.64.tar.xz",
         "needsAuth": false,
-        "sha256": "69b5be1a867fd99524f9914dfee900a1ac386cf4e74c4a63768c05dc4d2b2b0b",
+        "sha256": "729480a81fc3b3bd105bd0c92e108ee1caaac7840cc168cb32b0f9db8759a28a",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/2.0.60/headless/linux64",
-        "version": "2.0.60"
+        "url": "https://factorio.com/get-download/2.0.64/headless/linux64",
+        "version": "2.0.64"
       },
       "stable": {
         "candidateHashFilenames": [
