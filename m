From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/33] electron-source.electron_43: 43.7.1 -> 43.7.2
Date: Fri, 09 Oct 2026 08:28:03 +0000
Message-ID: <572052.patch.ce068e1ba420@nixpkgs.nixlore.dev>
In-Reply-To: <572052@nixpkgs.nixlore.dev>
References: <572052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572052/commits/ce068e1ba4209cf54f08a900bc809cb400e5cb10
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.7.2
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.7.1...v43.7.2

(cherry picked from commit cb79fd6bc4dad6687728f1059830446b3a53949b)
---
 pkgs/development/tools/electron/info.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index eb1b9d31cf7e..27437b9bdd5a 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -1478,10 +1478,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-J3VAS0pWY4420tQsR+l0mw8MC53o9e9DbHdx0N8ClDw=",
+                    "hash": "sha256-T/wtSuVJx+qF6L8qlmz9+raBklGuAQm6NTGyB1lheyE=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v43.7.1"
+                    "tag": "v43.7.2"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -2841,7 +2841,7 @@
         },
         "modules": "148",
         "node": "24.21.0",
-        "version": "43.7.1"
+        "version": "43.7.2"
     },
     "44": {
         "chrome": "152.0.7977.78",
