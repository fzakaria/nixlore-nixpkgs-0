From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/19] electron-source.electron_41: 41.10.2 -> 41.10.3
Date: Thu, 23 Jul 2026 12:50:57 +0000
Message-ID: <544849.patch.155fe67aa5dc@nixpkgs.nixlore.dev>
In-Reply-To: <544849@nixpkgs.nixlore.dev>
References: <544849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544849/commits/155fe67aa5dc371d82ef5643efb97008d017b327
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v41.10.3
- Diff: https://github.com/electron/electron/compare/refs/tags/v41.10.2...v41.10.3
---
 pkgs/development/tools/electron/info.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index e795884fa5f5..3ff522015e2a 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -56,10 +56,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-Zcmf8bouUP1jUIR01nXi8nCf7wi8w04eWkQyoOPH89o=",
+                    "hash": "sha256-5dxL/+24XgRtShYUYDPEiTEWWSs4fRAZGs9KbwHepYw=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v41.10.2"
+                    "tag": "v41.10.3"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -1403,7 +1403,7 @@
         },
         "modules": "145",
         "node": "24.18.0",
-        "version": "41.10.2"
+        "version": "41.10.3"
     },
     "42": {
         "chrome": "148.0.7778.280",
