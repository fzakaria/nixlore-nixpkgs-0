From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/18] electron-source.electron_44: 44.10.2 -> 44.11.2
Date: Thu, 12 Nov 2026 11:36:42 +0000
Message-ID: <587148.patch.71edaeb8fc05@nixpkgs.nixlore.dev>
In-Reply-To: <587148@nixpkgs.nixlore.dev>
References: <587148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587148/commits/71edaeb8fc058bbae24910d422c73d3f98813f5a
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v44.11.2
- Diff: https://github.com/electron/electron/compare/refs/tags/v44.10.2...v44.11.2
---
 pkgs/development/tools/electron/info.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index e619965b3fcb..f41ec41573c4 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -1511,10 +1511,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-fSNl6E5hGTySg+2GiBnL8tE7L/SjEPEA4z7aIm1RuPA=",
+                    "hash": "sha256-L9l69E1Q8i0FolaLFquRjSWx26d+OkOORkJiaHvUT5Y=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v44.10.2"
+                    "tag": "v44.11.2"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -2924,7 +2924,7 @@
         },
         "modules": "149",
         "node": "24.22.2",
-        "version": "44.10.2"
+        "version": "44.11.2"
     },
     "45": {
         "chrome": "156.0.8078.80",
