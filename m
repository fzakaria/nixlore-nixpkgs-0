From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] electron-source.electron_40: 40.10.1 -> 40.10.2
Date: Thu, 21 May 2026 08:05:52 +0000
Message-ID: <522548.patch.84d3a10d69f7@nixpkgs.nixlore.dev>
In-Reply-To: <522548@nixpkgs.nixlore.dev>
References: <522548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522548/commits/84d3a10d69f7f5e21b30d4a80a2f979dccbfd155
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v40.10.2
- Diff: https://github.com/electron/electron/compare/refs/tags/v40.10.1...v40.10.2
---
 pkgs/development/tools/electron/info.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index ee5d98f7fb16..9428de69bc23 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -1406,10 +1406,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-0koDZtv9T/Jkg3cndIp/1ThYa3hgFf4UfwpY8yliyaY=",
+                    "hash": "sha256-zpM+4Jok6FGaSKH4JxHKf9xrWNbdEVUBvgvd3Q9JnlU=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v40.10.1"
+                    "tag": "v40.10.2"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -2737,7 +2737,7 @@
         },
         "modules": "143",
         "node": "24.15.0",
-        "version": "40.10.1"
+        "version": "40.10.2"
     },
     "41": {
         "chrome": "146.0.7680.216",
