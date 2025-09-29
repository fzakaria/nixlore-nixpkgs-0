From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] electron-source.electron_38: 38.1.2 -> 38.2.0
Date: Mon, 29 Sep 2025 21:28:07 +0000
Message-ID: <447306.patch.90e05d911833@nixpkgs.nixlore.dev>
In-Reply-To: <447306@nixpkgs.nixlore.dev>
References: <447306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447306/commits/90e05d91183390fb46de646e9620c4aab9b5e0d6
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v38.2.0
- Diff: https://github.com/electron/electron/compare/refs/tags/v38.1.2...v38.2.0
---
 pkgs/development/tools/electron/info.json | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index c1673a10b84f..6bc1079b6481 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -2712,10 +2712,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-xeRBL6x0kzPTjzCk9eR7aDFJcdZtKgxAZN7SSCPbRJQ=",
+                    "hash": "sha256-XlMLp3I7nQmlaqTbwwAzg4r17t4f5/C69nGDtJj/r0g=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v38.1.2"
+                    "tag": "v38.2.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -3974,9 +3974,9 @@
                 "fetcher": "fetchFromGitiles"
             }
         },
-        "electron_yarn_hash": "0iqvdzggcb35yiarmd1n72sdkzy482qzj385286vnwanc93hls6s",
+        "electron_yarn_hash": "1knhw3blk3bl2a8nl58ik272qj2q0cpqiih5gcsds1na3bbkbn2z",
         "modules": "139",
         "node": "22.19.0",
-        "version": "38.1.2"
+        "version": "38.2.0"
     }
 }
