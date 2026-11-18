From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] electron-source.electron_43: 43.8.10 -> 43.8.11
Date: Wed, 18 Nov 2026 14:21:51 +0000
Message-ID: <589934.patch.6053a7bf0d56@nixpkgs.nixlore.dev>
In-Reply-To: <589934@nixpkgs.nixlore.dev>
References: <589934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589934/commits/6053a7bf0d56a329e20ead293b793a4d2f407195
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.8.11
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.8.10...v43.8.11

(cherry picked from commit 5c2379947f3d5baf55cb50061ac195d71f7130a2)
---
 pkgs/development/tools/electron/info.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 815d4ec05bed..07942901cb7b 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -64,10 +64,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-CQNYtFdWvVIWNJyuav5gPjY+D8n931K1OMVbs5+LDIw=",
+                    "hash": "sha256-CxGPt6yJq5NXZhlPl3u+lOR3dKH+KG/OHILqWhQC1uk=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v43.8.10"
+                    "tag": "v43.8.11"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -1444,7 +1444,7 @@
         },
         "modules": "148",
         "node": "24.22.1",
-        "version": "43.8.10"
+        "version": "43.8.11"
     },
     "44": {
         "chrome": "152.0.7977.169",
