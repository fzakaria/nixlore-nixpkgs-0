From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/43] electron-source.electron_42: 42.11.4 -> 42.11.5
Date: Mon, 14 Sep 2026 14:35:22 +0000
Message-ID: <563238.patch.6fb136e8869f@nixpkgs.nixlore.dev>
In-Reply-To: <563238@nixpkgs.nixlore.dev>
References: <563238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563238/commits/6fb136e8869fc4cad2f2d7e81f672e67e608b1fc
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v42.11.5
- Diff: https://github.com/electron/electron/compare/refs/tags/v42.11.4...v42.11.5
---
 pkgs/development/tools/electron/info.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index b935b3ac2d9e..621cf3ed9852 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -56,10 +56,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-+MsmqTymYRajIWG4cIZQTj05K/CnOM+Cs4mnLPS5A2I=",
+                    "hash": "sha256-Vw0MLtbSxyA9s5SPfqqORfaCADBH2iOEVlJ8Zp+AXSw=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v42.11.4"
+                    "tag": "v42.11.5"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -1411,7 +1411,7 @@
         },
         "modules": "146",
         "node": "24.19.0",
-        "version": "42.11.4"
+        "version": "42.11.5"
     },
     "43": {
         "chrome": "150.0.7871.250",
