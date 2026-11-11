From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] electron-source.electron_44: 44.10.1 -> 44.10.2
Date: Wed, 11 Nov 2026 09:15:27 +0000
Message-ID: <586630.patch.022ead51d15e@nixpkgs.nixlore.dev>
In-Reply-To: <586630@nixpkgs.nixlore.dev>
References: <586630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586630/commits/022ead51d15e9710012c58aec9e08c0f0f71b4a4
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v44.10.2
- Diff: https://github.com/electron/electron/compare/refs/tags/v44.10.1...v44.10.2

(cherry picked from commit b2205dcd3d0e81c4b49358cd9871f73b1a67ca59)
---
 pkgs/development/tools/electron/info.json | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index f685a8c66b30..19f5e1f2e9ad 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -1511,10 +1511,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-1EAVio/DTggBz63R/uhFTRxNi+eURSpGvnX2WuemBno=",
+                    "hash": "sha256-fSNl6E5hGTySg+2GiBnL8tE7L/SjEPEA4z7aIm1RuPA=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v44.10.1"
+                    "tag": "v44.10.2"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -1864,10 +1864,10 @@
             },
             "src/third_party/electron_node": {
                 "args": {
-                    "hash": "sha256-I+ArwuoobibS6JxQ1tTP63B8e7yrv6xqp+R+GXs7NOE=",
+                    "hash": "sha256-eopWsv1cZaBYFFcj5wwYiZKBhzqyHquwC4sd5MDz9WY=",
                     "owner": "nodejs",
                     "repo": "node",
-                    "tag": "v24.22.1"
+                    "tag": "v24.22.2"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -2923,7 +2923,7 @@
             }
         },
         "modules": "149",
-        "node": "24.22.1",
-        "version": "44.10.1"
+        "node": "24.22.2",
+        "version": "44.10.2"
     }
 }
