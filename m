From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/31] electron-source.electron_40: 40.9.2 -> 40.9.3
Date: Mon, 18 May 2026 14:15:20 +0000
Message-ID: <521597.patch.1860becc29a7@nixpkgs.nixlore.dev>
In-Reply-To: <521597@nixpkgs.nixlore.dev>
References: <521597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521597/commits/1860becc29a7944ea6a62bf354f05d45483e931b
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v40.9.3
- Diff: https://github.com/electron/electron/compare/refs/tags/v40.9.2...v40.9.3

(cherry picked from commit 85fb87c98a17a75c4151b524d493b777002c94eb)
---
 pkgs/development/tools/electron/info.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 038d843320eb..70166c3d4806 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -1404,10 +1404,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-wTKT4XA0ylL5uUZWfp9XhxiGUkfXrtEzw3Pw+nGwr4w=",
+                    "hash": "sha256-jXPyJKuxYcACj9uvGmnTC3gv5YO/5sxQ9LUuM33Dnf0=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v40.9.2"
+                    "tag": "v40.9.3"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -2693,7 +2693,7 @@
         "electron_yarn_hash": "sha256-0P2Kt1uJA0lmZjIOr4Bpu6NDl4CwEKEgRz/B92oCs9M=",
         "modules": "143",
         "node": "24.14.1",
-        "version": "40.9.2"
+        "version": "40.9.3"
     },
     "41": {
         "chrome": "146.0.7680.188",
