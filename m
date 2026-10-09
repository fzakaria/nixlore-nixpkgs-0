From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/33] electron-source.electron_43: 43.7.9 -> 43.7.11
Date: Fri, 09 Oct 2026 08:28:29 +0000
Message-ID: <572052.patch.8842fec713c2@nixpkgs.nixlore.dev>
In-Reply-To: <572052@nixpkgs.nixlore.dev>
References: <572052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572052/commits/8842fec713c2c9d7da94c45642be69df42ddcf4d
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.7.11
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.7.9...v43.7.11

(cherry picked from commit e8993ee39b0603845433f6286e417cb8c1a499d8)
---
 pkgs/development/tools/electron/info.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 2f3ca267efa3..dbc9286307e4 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -1504,10 +1504,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-+73dtsqtav1M6LouBnUMceyonB+MFMR1EzXjsmABoKo=",
+                    "hash": "sha256-tB4xqttVDCRSxP1jnAXCWKWtVSrVXc+ml2FvzdJns0o=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v43.7.9"
+                    "tag": "v43.7.11"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -2893,7 +2893,7 @@
         },
         "modules": "148",
         "node": "24.21.0",
-        "version": "43.7.9"
+        "version": "43.7.11"
     },
     "44": {
         "chrome": "152.0.7977.130",
