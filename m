From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] electron-source.electron_43: 43.8.9 -> 43.8.10
Date: Thu, 12 Nov 2026 11:36:50 +0000
Message-ID: <587148.patch.e536c7a361ad@nixpkgs.nixlore.dev>
In-Reply-To: <587148@nixpkgs.nixlore.dev>
References: <587148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587148/commits/e536c7a361ad90a7505c57d516e22f177b64a8d5
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.8.10
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.8.9...v43.8.10
---
 pkgs/development/tools/electron/info.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 316e6e101b43..add8dcb584d6 100644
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
