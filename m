From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] electron-source.electron_42: 42.1.0 -> 42.2.0
Date: Thu, 28 May 2026 18:55:05 +0000
Message-ID: <525317.patch.886299c6a65d@nixpkgs.nixlore.dev>
In-Reply-To: <525317@nixpkgs.nixlore.dev>
References: <525317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525317/commits/886299c6a65dc44029d46c2bfefb11b91a8fb817
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v42.2.0
- Diff: https://github.com/electron/electron/compare/refs/tags/v42.1.0...v42.2.0

(cherry picked from commit 401586866891a9e2d8b8a5984c71e7f001da86b5)
---
 pkgs/development/tools/electron/info.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 6197257ea9b3..fe290aafe85b 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -2852,10 +2852,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-QVWPIw2G5ai9dCLZ6K1ZuJKydMFexA17X1gtB3XeXKc=",
+                    "hash": "sha256-UshbCxXPTrY2YQetb0B8OLohlLhQ1EHbl/zP7eNV9Yk=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v42.1.0"
+                    "tag": "v42.2.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -4207,6 +4207,6 @@
         },
         "modules": "146",
         "node": "24.15.0",
-        "version": "42.1.0"
+        "version": "42.2.0"
     }
 }
