From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/18] electron-source.electron_41: 41.6.1 -> 41.7.0
Date: Thu, 28 May 2026 18:55:04 +0000
Message-ID: <525317.patch.e008becebc52@nixpkgs.nixlore.dev>
In-Reply-To: <525317@nixpkgs.nixlore.dev>
References: <525317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525317/commits/e008becebc525098da699790eda22b3c0ddb8b59
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v41.7.0
- Diff: https://github.com/electron/electron/compare/refs/tags/v41.6.1...v41.7.0

(cherry picked from commit 73df9eb6e6230a984854ceec8ecec7d31e9cd88e)
---
 pkgs/development/tools/electron/info.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 91448844cacb..6197257ea9b3 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -1446,10 +1446,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-0i3h/60XFgtX3/uJ5wI36o1EU0nKn0HawXBzv8RJuKs=",
+                    "hash": "sha256-MmVCtlvDxDKjWE45uhBI4bs0Qel5pBpbGuhHlQ4OzOg=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v41.6.1"
+                    "tag": "v41.7.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -2793,7 +2793,7 @@
         },
         "modules": "145",
         "node": "24.15.0",
-        "version": "41.6.1"
+        "version": "41.7.0"
     },
     "42": {
         "chrome": "148.0.7778.97",
