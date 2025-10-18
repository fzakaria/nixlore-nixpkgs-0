From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] electron-source.electron_36: 36.9.2 -> 36.9.4
Date: Sat, 18 Oct 2025 11:15:08 +0000
Message-ID: <453195.patch.e87f46be08af@nixpkgs.nixlore.dev>
In-Reply-To: <453195@nixpkgs.nixlore.dev>
References: <453195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453195/commits/e87f46be08afa868cddba1585aaefd15b244a03a
X-GitHub-Login: jprudent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v36.9.4
- Diff: https://github.com/electron/electron/compare/refs/tags/v36.9.2...v36.9.4

(cherry picked from commit 0669b884307be3194219f3fe6133c9ae1c8a7b67)
---
 pkgs/development/tools/electron/info.json | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 6bc1079b6481..864cac26f8dd 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -56,10 +56,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-iVs4TcW6ymx+vmYabOZnYbHLwHsnuTb/2iXfQYOZnho=",
+                    "hash": "sha256-7+WcLF6RjoN+MZyo4nVr8n/PpJHbzn12VSXsv6LfwH0=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v36.9.2"
+                    "tag": "v36.9.4"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -1318,10 +1318,10 @@
                 "fetcher": "fetchFromGitiles"
             }
         },
-        "electron_yarn_hash": "1lqvsfr1w32n4as7g7ms49jjdfw7sl1fyvg2640cpdgjs4dd96ky",
+        "electron_yarn_hash": "0hm126bl9cscs2mjb3yx2yr4b22agqp9r0c5kv25r3lvc020r9pk",
         "modules": "135",
         "node": "22.19.0",
-        "version": "36.9.2"
+        "version": "36.9.4"
     },
     "37": {
         "chrome": "138.0.7204.251",
