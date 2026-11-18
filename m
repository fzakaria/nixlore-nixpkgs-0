From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/18] electron-source.electron_43: 43.8.9 -> 43.8.10
Date: Wed, 18 Nov 2026 14:21:45 +0000
Message-ID: <589934.patch.1b7d7cd81474@nixpkgs.nixlore.dev>
In-Reply-To: <589934@nixpkgs.nixlore.dev>
References: <589934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589934/commits/1b7d7cd8147470cf51aee47840383931aceba6db
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.8.10
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.8.9...v43.8.10

(cherry picked from commit e536c7a361ad90a7505c57d516e22f177b64a8d5)
---
 pkgs/development/tools/electron/info.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index f41ec41573c4..0e52ed12e3a7 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -64,10 +64,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-rVdzfBmXpe5LBlfN6bH2xzXIUxR7fkA2GSug4pLRvsU=",
+                    "hash": "sha256-CQNYtFdWvVIWNJyuav5gPjY+D8n931K1OMVbs5+LDIw=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v43.8.9"
+                    "tag": "v43.8.10"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -1444,7 +1444,7 @@
         },
         "modules": "148",
         "node": "24.22.1",
-        "version": "43.8.9"
+        "version": "43.8.10"
     },
     "44": {
         "chrome": "152.0.7977.169",
