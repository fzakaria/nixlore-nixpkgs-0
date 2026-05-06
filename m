From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/31] electron-source.electron_39: 39.8.9 -> 39.8.10
Date: Wed, 06 May 2026 10:42:23 +0000
Message-ID: <517263.patch.7030d62ff3ea@nixpkgs.nixlore.dev>
In-Reply-To: <517263@nixpkgs.nixlore.dev>
References: <517263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517263/commits/7030d62ff3ea5469934942832933a3da3e4eb104
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v39.8.10
- Diff: https://github.com/electron/electron/compare/refs/tags/v39.8.9...v39.8.10
---
 pkgs/development/tools/electron/info.json | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index beaa260c6b50..aed6778fc263 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -56,10 +56,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-y2aqNUsE8XmM+SoLThECL2J5b4NVydj0WAoy7t4AiJg=",
+                    "hash": "sha256-7hMzrFN/W37fq4bNPk5910UHy/ItMkHol/SmK1Uip6c=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v39.8.9"
+                    "tag": "v39.8.10"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -1342,10 +1342,10 @@
                 "fetcher": "fetchFromGitiles"
             }
         },
-        "electron_yarn_hash": "sha256-4wVNDVy8SMZgh3tTzytUveyBv0MwLlWpjwDgC/+WYVM=",
+        "electron_yarn_hash": "sha256-ZaVee6smW2Gf4tkC1xTTl4a4fBDXaeT7Mtt7del6l8o=",
         "modules": "140",
         "node": "22.22.1",
-        "version": "39.8.9"
+        "version": "39.8.10"
     },
     "40": {
         "chrome": "144.0.7559.236",
