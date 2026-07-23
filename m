From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/19] electron-source.electron_42: 42.7.0 -> 42.7.1
Date: Thu, 23 Jul 2026 12:50:58 +0000
Message-ID: <544849.patch.c654dd70f5a1@nixpkgs.nixlore.dev>
In-Reply-To: <544849@nixpkgs.nixlore.dev>
References: <544849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544849/commits/c654dd70f5a18b2da3305bd908fe9e3db5c3ab82
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v42.7.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v42.7.0...v42.7.1
---
 pkgs/development/tools/electron/info.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 3ff522015e2a..0f83a59aacbe 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -1462,10 +1462,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-9BwUlWGAFdC0fODJDXyFLmI5rf1GZrHAcuwCVrOGDN4=",
+                    "hash": "sha256-1EUoEiND6qF+Lj+SEXvJe5zP5uLnvGEU7GRATk4h1J4=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v42.7.0"
+                    "tag": "v42.7.1"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -2817,7 +2817,7 @@
         },
         "modules": "146",
         "node": "24.18.0",
-        "version": "42.7.0"
+        "version": "42.7.1"
     },
     "43": {
         "chrome": "150.0.7871.114",
