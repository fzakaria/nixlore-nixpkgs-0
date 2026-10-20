From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/23] electron-source.electron_44: 44.9.1 -> 44.9.3
Date: Tue, 20 Oct 2026 17:22:27 +0000
Message-ID: <576479.patch.bc76bc097e78@nixpkgs.nixlore.dev>
In-Reply-To: <576479@nixpkgs.nixlore.dev>
References: <576479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576479/commits/bc76bc097e7818a40537edc666044d90ae70d239
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v44.9.3
- Diff: https://github.com/electron/electron/compare/refs/tags/v44.9.1...v44.9.3

(cherry picked from commit d0c40cf8e047e9f6eb7576b615a4ed9953429a7d)
---
 pkgs/development/tools/electron/info.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index ce69f0fa25ef..02fa80769a18 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -2951,10 +2951,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-fBhtdMzhspUyXDxIU9ylkand7skyqi49DgMSLDnxtG4=",
+                    "hash": "sha256-9FaI//rjfeUeVlcqTITMiHb4Cuk7npzEggrhoJhYTrs=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v44.9.1"
+                    "tag": "v44.9.3"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -4364,6 +4364,6 @@
         },
         "modules": "149",
         "node": "24.22.0",
-        "version": "44.9.1"
+        "version": "44.9.3"
     }
 }
