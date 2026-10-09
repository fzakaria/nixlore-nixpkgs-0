From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/33] electron-source.electron_42: 42.11.12 -> 42.11.14
Date: Fri, 09 Oct 2026 08:28:28 +0000
Message-ID: <572052.patch.840610a38b70@nixpkgs.nixlore.dev>
In-Reply-To: <572052@nixpkgs.nixlore.dev>
References: <572052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572052/commits/840610a38b70c4ee1f45b279b38b55ae2b79bdf0
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v42.11.14
- Diff: https://github.com/electron/electron/compare/refs/tags/v42.11.12...v42.11.14

(cherry picked from commit b5a740e1c927c1e85abeff035730b3ccb4318c1a)
---
 pkgs/development/tools/electron/info.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 03ca2e4202a5..2f3ca267efa3 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -56,10 +56,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-6DljGhYdvz0QDK9F4Iz3rK76baRNnmMcOS3hBm69K+Q=",
+                    "hash": "sha256-P/zoInRtKQXlzPkyu+f4LW5rgIp/5VTY7yaQB5Jo8Ag=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v42.11.12"
+                    "tag": "v42.11.14"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -1437,7 +1437,7 @@
         },
         "modules": "146",
         "node": "24.19.0",
-        "version": "42.11.12"
+        "version": "42.11.14"
     },
     "43": {
         "chrome": "150.0.7871.250",
