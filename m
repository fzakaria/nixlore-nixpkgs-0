From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] electron-source.electron_43: 43.8.1 -> 43.8.3
Date: Wed, 21 Oct 2026 12:11:21 +0000
Message-ID: <576806.patch.f3f8fe7aff58@nixpkgs.nixlore.dev>
In-Reply-To: <576806@nixpkgs.nixlore.dev>
References: <576806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576806/commits/f3f8fe7aff583576241881a936d5ff8492524fad
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.8.3
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.8.1...v43.8.3
---
 pkgs/development/tools/electron/info.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index a14c180e65dd..ce69f0fa25ef 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -1504,10 +1504,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-+DQQS9WzQ6U/4XVslYfaYLP13d/ouHF6pVPLzeKcUfg=",
+                    "hash": "sha256-adUyEUqbjAEfBYxBPaeRPDtoTkwuBGMHIR6YZJ5e6qE=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v43.8.1"
+                    "tag": "v43.8.3"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -2884,7 +2884,7 @@
         },
         "modules": "148",
         "node": "24.22.0",
-        "version": "43.8.1"
+        "version": "43.8.3"
     },
     "44": {
         "chrome": "152.0.7977.167",
