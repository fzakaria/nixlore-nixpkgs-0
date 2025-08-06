From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] electron-source.electron_36: 36.7.1 -> 36.7.3
Date: Wed, 06 Aug 2025 11:23:21 +0000
Message-ID: <431422.patch.6c5d98585f92@nixpkgs.nixlore.dev>
In-Reply-To: <431422@nixpkgs.nixlore.dev>
References: <431422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431422/commits/6c5d98585f929b4f978b23c333af7035deecc532
X-GitHub-Login: JacoMalan1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v36.7.3
- Diff: https://github.com/electron/electron/compare/refs/tags/v36.7.1...v36.7.3

(cherry picked from commit f3aa141cc156bb05892878d0ab60da3c5095b736)
---
 pkgs/development/tools/electron/info.json | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index bccecd057e11..4f1360aa1a56 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -1366,10 +1366,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-/5e0R3R3RRsRNcYYHqb/VJ8DIXc528baIccnQocoxwU=",
+                    "hash": "sha256-XywLLfMxQEMkRW9yev9tz52GxW0Hkg8DkdcBg4hTmCw=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v36.7.1"
+                    "tag": "v36.7.3"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -1695,10 +1695,10 @@
             },
             "src/third_party/electron_node": {
                 "args": {
-                    "hash": "sha256-UFKajmYdtI645aCY8lX8X7mCZv7/k458u72cnqk25RI=",
+                    "hash": "sha256-Qog6QBWGikETuaGj1rWTMe8q9bMu1HSK8HBUrldVnpI=",
                     "owner": "nodejs",
                     "repo": "node",
-                    "tag": "v22.17.0"
+                    "tag": "v22.17.1"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -2628,10 +2628,10 @@
                 "fetcher": "fetchFromGitiles"
             }
         },
-        "electron_yarn_hash": "10n86jnzcq8kh0nk29ljw9wi1fgj13f07h92b009i1dryagliyrs",
+        "electron_yarn_hash": "1lzjbq2r81hlzrhr7rxdfjq6z4h3k1106azn7mraj00d91cyp0af",
         "modules": "135",
-        "node": "22.17.0",
-        "version": "36.7.1"
+        "node": "22.17.1",
+        "version": "36.7.3"
     },
     "37": {
         "chrome": "138.0.7204.100",
