From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] electron-source.electron_42: 42.1.0 -> 42.2.0
Date: Thu, 21 May 2026 08:05:51 +0000
Message-ID: <522548.patch.401586866891@nixpkgs.nixlore.dev>
In-Reply-To: <522548@nixpkgs.nixlore.dev>
References: <522548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522548/commits/401586866891a9e2d8b8a5984c71e7f001da86b5
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v42.2.0
- Diff: https://github.com/electron/electron/compare/refs/tags/v42.1.0...v42.2.0
---
 pkgs/development/tools/electron/info.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index f59eda89a1bd..ee5d98f7fb16 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -4202,10 +4202,10 @@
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
@@ -5557,6 +5557,6 @@
         },
         "modules": "146",
         "node": "24.15.0",
-        "version": "42.1.0"
+        "version": "42.2.0"
     }
 }
