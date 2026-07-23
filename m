From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/19] electron-source.electron_41: 41.9.1 -> 41.10.2
Date: Thu, 23 Jul 2026 12:50:48 +0000
Message-ID: <544849.patch.31015bf18b92@nixpkgs.nixlore.dev>
In-Reply-To: <544849@nixpkgs.nixlore.dev>
References: <544849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544849/commits/31015bf18b923709725879797e551a1d0921099f
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v41.10.2
- Diff: https://github.com/electron/electron/compare/refs/tags/v41.9.1...v41.10.2
---
 pkgs/development/tools/electron/info.json | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 06deb15e948d..4edd2df5c288 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -56,10 +56,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-n7Ev30z9CSqMUifcjrInlk66WH0sfb1jFPcA0/vJOd4=",
+                    "hash": "sha256-Zcmf8bouUP1jUIR01nXi8nCf7wi8w04eWkQyoOPH89o=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v41.9.1"
+                    "tag": "v41.10.2"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -393,10 +393,10 @@
             },
             "src/third_party/electron_node": {
                 "args": {
-                    "hash": "sha256-LUV3ieY+bQ6qhft+xeTSxPuTlnmpbxkRIcIVBz86Aco=",
+                    "hash": "sha256-jlyRCBNU4YV5NKwsibJFcp7dRerfDlNFoCjWU1H1aqE=",
                     "owner": "nodejs",
                     "repo": "node",
-                    "tag": "v24.17.0"
+                    "tag": "v24.18.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -1402,8 +1402,8 @@
             }
         },
         "modules": "145",
-        "node": "24.17.0",
-        "version": "41.9.1"
+        "node": "24.18.0",
+        "version": "41.10.2"
     },
     "42": {
         "chrome": "148.0.7778.271",
