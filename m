From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/18] electron-source.electron_44: 44.11.2 -> 44.11.3
Date: Thu, 12 Nov 2026 11:36:51 +0000
Message-ID: <587148.patch.f4060a73e958@nixpkgs.nixlore.dev>
In-Reply-To: <587148@nixpkgs.nixlore.dev>
References: <587148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587148/commits/f4060a73e958045e99e8d875444d072814b52fa9
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v44.11.3
- Diff: https://github.com/electron/electron/compare/refs/tags/v44.11.2...v44.11.3
---
 pkgs/development/tools/electron/info.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index add8dcb584d6..2a75c1fb6a1f 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -1511,10 +1511,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-L9l69E1Q8i0FolaLFquRjSWx26d+OkOORkJiaHvUT5Y=",
+                    "hash": "sha256-itZYJ6BmJFSX+LcLb7elB1erDyj484cwhKikilQZgl8=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v44.11.2"
+                    "tag": "v44.11.3"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -2924,7 +2924,7 @@
         },
         "modules": "149",
         "node": "24.22.2",
-        "version": "44.11.2"
+        "version": "44.11.3"
     },
     "45": {
         "chrome": "156.0.8078.96",
