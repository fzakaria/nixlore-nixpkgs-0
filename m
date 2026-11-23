From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] electron-source.electron_43: 43.8.11 -> 43.8.12
Date: Mon, 23 Nov 2026 10:52:08 +0000
Message-ID: <592075.patch.001f82872dff@nixpkgs.nixlore.dev>
In-Reply-To: <592075@nixpkgs.nixlore.dev>
References: <592075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592075/commits/001f82872dffd48b9157edabebe4ae79c79f0c05
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.8.12
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.8.11...v43.8.12

(cherry picked from commit a4ad278334f1bf497350e03d8eff7f48b7577d30)
---
 pkgs/development/tools/electron/info.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index ce53b722d1e0..a8cb9e856824 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -64,10 +64,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-CxGPt6yJq5NXZhlPl3u+lOR3dKH+KG/OHILqWhQC1uk=",
+                    "hash": "sha256-3NL8pjkPZNLHbACpeDmMd9fDcXdAlH/f1pSG32WLxqY=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v43.8.11"
+                    "tag": "v43.8.12"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -1444,7 +1444,7 @@
         },
         "modules": "148",
         "node": "24.22.1",
-        "version": "43.8.11"
+        "version": "43.8.12"
     },
     "44": {
         "chrome": "152.0.7977.169",
