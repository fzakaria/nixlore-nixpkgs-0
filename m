From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] electron-source.electron_36: 36.8.1 -> 36.9.1
Date: Wed, 17 Sep 2025 13:59:42 +0000
Message-ID: <443751.patch.980c2b3b91be@nixpkgs.nixlore.dev>
In-Reply-To: <443751@nixpkgs.nixlore.dev>
References: <443751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443751/commits/980c2b3b91be8189c0edc5c6b026e8814f9e606f
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v36.9.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v36.8.1...v36.9.1
---
 pkgs/development/tools/electron/info.json | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 62668b28d7a0..3c2480289cfb 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -1364,10 +1364,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-2D+/tEwerVQt9wHp2ECirBbguftCXzAy5/zTJa1458A=",
+                    "hash": "sha256-36H0FNNB3QUFdO22BqtHcIys/J3WBsghaoA/3a8gaTM=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v36.8.1"
+                    "tag": "v36.9.1"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -1693,10 +1693,10 @@
             },
             "src/third_party/electron_node": {
                 "args": {
-                    "hash": "sha256-BspT1cIpjL7P5HlpqGlhmvLADae5XzVyyHAg/g9RISA=",
+                    "hash": "sha256-UiyMCw/ci9btcROpq6pJd5ur92hJzfRLjn6Bl2k7mcY=",
                     "owner": "nodejs",
                     "repo": "node",
-                    "tag": "v22.18.0"
+                    "tag": "v22.19.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -2628,8 +2628,8 @@
         },
         "electron_yarn_hash": "1lqvsfr1w32n4as7g7ms49jjdfw7sl1fyvg2640cpdgjs4dd96ky",
         "modules": "135",
-        "node": "22.18.0",
-        "version": "36.8.1"
+        "node": "22.19.0",
+        "version": "36.9.1"
     },
     "37": {
         "chrome": "138.0.7204.243",
