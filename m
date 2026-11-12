From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/18] electron-source.electron_43: 43.8.7 -> 43.8.9
Date: Thu, 12 Nov 2026 11:36:41 +0000
Message-ID: <587148.patch.a0a250ca29af@nixpkgs.nixlore.dev>
In-Reply-To: <587148@nixpkgs.nixlore.dev>
References: <587148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587148/commits/a0a250ca29af5e80072f154dbd25e0ecb5c4e971
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.8.9
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.8.7...v43.8.9
---
 pkgs/development/tools/electron/info.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 554a08fc4af2..e619965b3fcb 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -64,10 +64,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-h6Ta7HAs+50mSh8LII5Dpj3WZ5HGDYgSyMRibsqHwe4=",
+                    "hash": "sha256-rVdzfBmXpe5LBlfN6bH2xzXIUxR7fkA2GSug4pLRvsU=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v43.8.7"
+                    "tag": "v43.8.9"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -1444,7 +1444,7 @@
         },
         "modules": "148",
         "node": "24.22.1",
-        "version": "43.8.7"
+        "version": "43.8.9"
     },
     "44": {
         "chrome": "152.0.7977.169",
