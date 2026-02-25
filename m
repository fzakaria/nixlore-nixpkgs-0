From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] electron-source.electron_39: 39.6.1 -> 39.7.0
Date: Wed, 25 Feb 2026 20:33:11 +0000
Message-ID: <494145.patch.33ab8036139f@nixpkgs.nixlore.dev>
In-Reply-To: <494145@nixpkgs.nixlore.dev>
References: <494145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494145/commits/33ab8036139f5779b665fb3751185b41944be80d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v39.7.0
- Diff: https://github.com/electron/electron/compare/refs/tags/v39.6.1...v39.7.0

(cherry picked from commit 19ec06e9a464a6c350d4d33dee62a3bc63901297)
---
 pkgs/development/tools/electron/info.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 6628179434f1..7cd1a5505387 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -2712,10 +2712,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-mpc3PvMjRo/Y8fL5CsS9UiQdpfwfisCdlOi69xv/Ekc=",
+                    "hash": "sha256-vsFG0duhBkf3TJGSTLEtPIxNYFavmrPklOKyNxdzbU0=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v39.6.1"
+                    "tag": "v39.7.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -4001,7 +4001,7 @@
         "electron_yarn_hash": "sha256-l24z99s6gwdwkAnFex/tFxLpOlN72SS0j1rWP0V3LmA=",
         "modules": "140",
         "node": "22.22.0",
-        "version": "39.6.1"
+        "version": "39.7.0"
     },
     "40": {
         "chrome": "144.0.7559.177",
