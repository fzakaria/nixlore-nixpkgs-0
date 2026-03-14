From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] electron-source.electron_39: 39.7.0 -> 39.8.2
Date: Sat, 14 Mar 2026 22:01:26 +0000
Message-ID: <499929.patch.1faee178fa5c@nixpkgs.nixlore.dev>
In-Reply-To: <499929@nixpkgs.nixlore.dev>
References: <499929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499929/commits/1faee178fa5caa51eb544f3464ae7cb50bac7aec
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v39.8.2
- Diff: https://github.com/electron/electron/compare/refs/tags/v39.7.0...v39.8.2

(cherry picked from commit 9dcb1ff7d1085c9d5cff339a149e0cebdad14d3b)
---
 pkgs/development/tools/electron/info.json | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index febdee5322f9..c6b0a6f211f6 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -2712,10 +2712,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-vsFG0duhBkf3TJGSTLEtPIxNYFavmrPklOKyNxdzbU0=",
+                    "hash": "sha256-RveQxDKnvEMdijWO1w3qVME64bc/EPosyv5qS1BUQTc=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v39.7.0"
+                    "tag": "v39.8.2"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -3049,10 +3049,10 @@
             },
             "src/third_party/electron_node": {
                 "args": {
-                    "hash": "sha256-+/hfkGo3X0bM90vS2uto+6ax4PzMk8ME4BDtQPULOCg=",
+                    "hash": "sha256-LP43+y5UC91tisM8EHj8l27El403k7kOVJeFqpZCgfQ=",
                     "owner": "nodejs",
                     "repo": "node",
-                    "tag": "v22.22.0"
+                    "tag": "v22.22.1"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -4000,8 +4000,8 @@
         },
         "electron_yarn_hash": "sha256-l24z99s6gwdwkAnFex/tFxLpOlN72SS0j1rWP0V3LmA=",
         "modules": "140",
-        "node": "22.22.0",
-        "version": "39.7.0"
+        "node": "22.22.1",
+        "version": "39.8.2"
     },
     "40": {
         "chrome": "144.0.7559.220",
