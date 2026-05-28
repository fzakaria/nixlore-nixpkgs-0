From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/18] electron-source.electron_41: 41.7.0 -> 41.7.1
Date: Thu, 28 May 2026 18:50:01 +0000
Message-ID: <525315.patch.cbbbe031c1a5@nixpkgs.nixlore.dev>
In-Reply-To: <525315@nixpkgs.nixlore.dev>
References: <525315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525315/commits/cbbbe031c1a5547a18c96638b49f39ffa2cbff9a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v41.7.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v41.7.0...v41.7.1

(cherry picked from commit 56c67f7f2a4bba80bc3dc6a509c4f67e2a413e3e)
---
 pkgs/development/tools/electron/info.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 510caff67140..aad1eaca97c8 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -1446,10 +1446,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-MmVCtlvDxDKjWE45uhBI4bs0Qel5pBpbGuhHlQ4OzOg=",
+                    "hash": "sha256-8I/3aDZgi5iIwujKnUQ/Uxx2VeFAuwvCPXgPl04HQdg=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v41.7.0"
+                    "tag": "v41.7.1"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -2793,7 +2793,7 @@
         },
         "modules": "145",
         "node": "24.15.0",
-        "version": "41.7.0"
+        "version": "41.7.1"
     },
     "42": {
         "chrome": "148.0.7778.97",
