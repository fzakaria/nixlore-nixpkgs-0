From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/43] electron-source.electron_43: 43.7.0 -> 43.7.1
Date: Mon, 14 Sep 2026 14:35:14 +0000
Message-ID: <563238.patch.61c048339a6e@nixpkgs.nixlore.dev>
In-Reply-To: <563238@nixpkgs.nixlore.dev>
References: <563238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563238/commits/61c048339a6e42c299931aceb87cea32b464321d
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.7.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.7.0...v43.7.1
---
 pkgs/development/tools/electron/info.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index cc92eca12281..a88b041b361b 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -1478,10 +1478,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-6G4klPwXPZ+I9WUU9DZEoX6jwmuqI2IEE8jrqGoIDZc=",
+                    "hash": "sha256-J3VAS0pWY4420tQsR+l0mw8MC53o9e9DbHdx0N8ClDw=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v43.7.0"
+                    "tag": "v43.7.1"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -2841,7 +2841,7 @@
         },
         "modules": "148",
         "node": "24.21.0",
-        "version": "43.7.0"
+        "version": "43.7.1"
     },
     "44": {
         "chrome": "152.0.7977.78",
