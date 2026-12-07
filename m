From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] chatgpt: 26.1123.101703 -> 26.1201.41126
Date: Mon, 07 Dec 2026 02:44:37 +0000
Message-ID: <598565.patch.16573d8c069b@nixpkgs.nixlore.dev>
In-Reply-To: <598565@nixpkgs.nixlore.dev>
References: <598565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598565/commits/16573d8c069bc8d8631d6c969ae86c0ea0753904
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4a90a6f7d23dcf9562d8e057b8882e3d58e8fd58)
---
 pkgs/by-name/ch/chatgpt/source.json | 30 ++++++++++++++---------------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ch/chatgpt/source.json b/pkgs/by-name/ch/chatgpt/source.json
index 7843ff61c086..1de065e4cc14 100644
--- a/pkgs/by-name/ch/chatgpt/source.json
+++ b/pkgs/by-name/ch/chatgpt/source.json
@@ -1,36 +1,36 @@
 {
   "aarch64-darwin": {
-    "version": "26.1123.101703",
+    "version": "26.1201.41126",
     "src": {
-      "url": "https://persistent.oaistatic.com/codex-app-prod/ChatGPT-darwin-arm64-26.1123.101703.zip",
-      "hash": "sha256-Jy7erha8cCtuJe6wQBU7EM3iZgRkXorxTune0LyP40o="
+      "url": "https://persistent.oaistatic.com/codex-app-prod/ChatGPT-darwin-arm64-26.1201.41126.zip",
+      "hash": "sha256-pIQ5JYk+1mBg6LPJrnp39VVrC57fkzSOIv1TMdyAbhM="
     }
   },
   "aarch64-linux": {
-    "version": "26.1123.101703",
+    "version": "26.1201.41126",
     "src": {
-      "url": "https://persistent.oaistatic.com/codex-app-prod/linux/deb/pool/main/c/chatgpt/chatgpt_26.1123.101703_arm64.deb",
-      "hash": "sha256-lurbHDs+siZYSccd0bleqkghA7OUD/ihJQ+o6siYY5E="
+      "url": "https://persistent.oaistatic.com/codex-app-prod/linux/deb/pool/main/c/chatgpt/chatgpt_26.1201.41126_arm64.deb",
+      "hash": "sha256-17tYELT3nFC5y2rx54QatrIC6oWT+A8C4QPWioZgTFs="
     },
     "primaryRuntime": {
-      "version": "26.1203.11240",
+      "version": "26.1205.12249",
       "src": {
-        "url": "https://persistent.oaistatic.com/codex-primary-runtime/26.1203.11240/codex-primary-runtime-linux-arm64-26.1203.11240.tar.xz",
-        "hash": "sha256-Jrt7GiXP7ctevs1GqrHNZ5KWpkqGJsmQyg2TUQEfoCI="
+        "url": "https://persistent.oaistatic.com/codex-primary-runtime/26.1205.12249/codex-primary-runtime-linux-arm64-26.1205.12249.tar.xz",
+        "hash": "sha256-/D7kg2Pnd3k+GskRqbF1LvzM1aAYqt5XhQtw419n6EQ="
       }
     }
   },
   "x86_64-linux": {
-    "version": "26.1123.101703",
+    "version": "26.1201.41126",
     "src": {
-      "url": "https://persistent.oaistatic.com/codex-app-prod/linux/deb/pool/main/c/chatgpt/chatgpt_26.1123.101703_amd64.deb",
-      "hash": "sha256-lun+GgfX2Bj7p/0BZFpf+OxKm8cXy3ICjN9YbZj/pzE="
+      "url": "https://persistent.oaistatic.com/codex-app-prod/linux/deb/pool/main/c/chatgpt/chatgpt_26.1201.41126_amd64.deb",
+      "hash": "sha256-02rnMWlplgWDMsKwOWHBnnUuXDMBXUJbgGjCX4dpWqY="
     },
     "primaryRuntime": {
-      "version": "26.1203.11240",
+      "version": "26.1205.12249",
       "src": {
-        "url": "https://persistent.oaistatic.com/codex-primary-runtime/26.1203.11240/codex-primary-runtime-linux-x64-26.1203.11240.tar.xz",
-        "hash": "sha256-T1wJ8EEREiVsuHK4l40lFiPoCzsrYGJtnbp4yMOZWA8="
+        "url": "https://persistent.oaistatic.com/codex-primary-runtime/26.1205.12249/codex-primary-runtime-linux-x64-26.1205.12249.tar.xz",
+        "hash": "sha256-QRU6W5Ezx94JXGhGwWd/tjHLWzTADBBnKYXmTI8RK+8="
       }
     }
   }
