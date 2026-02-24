From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] electron-source.electron_39: 39.6.1 -> 39.7.0
Date: Tue, 24 Feb 2026 22:07:27 +0000
Message-ID: <493809.patch.19ec06e9a464@nixpkgs.nixlore.dev>
In-Reply-To: <493809@nixpkgs.nixlore.dev>
References: <493809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493809/commits/19ec06e9a464a6c350d4d33dee62a3bc63901297
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v39.7.0
- Diff: https://github.com/electron/electron/compare/refs/tags/v39.6.1...v39.7.0
---
 pkgs/development/tools/electron/info.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index cccbb481c0b3..e9ffdb35d87f 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -1380,10 +1380,10 @@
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
@@ -2669,7 +2669,7 @@
         "electron_yarn_hash": "sha256-l24z99s6gwdwkAnFex/tFxLpOlN72SS0j1rWP0V3LmA=",
         "modules": "140",
         "node": "22.22.0",
-        "version": "39.6.1"
+        "version": "39.7.0"
     },
     "40": {
         "chrome": "144.0.7559.177",
