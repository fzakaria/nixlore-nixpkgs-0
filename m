From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/18] electron-source.electron_43: 43.7.9 -> 43.7.11
Date: Fri, 09 Oct 2026 08:37:43 +0000
Message-ID: <572057.patch.e8993ee39b06@nixpkgs.nixlore.dev>
In-Reply-To: <572057@nixpkgs.nixlore.dev>
References: <572057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572057/commits/e8993ee39b0603845433f6286e417cb8c1a499d8
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.7.11
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.7.9...v43.7.11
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
