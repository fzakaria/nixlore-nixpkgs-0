From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] electron_39: 39.2.0 -> 39.2.2
Date: Wed, 19 Nov 2025 05:10:08 +0000
Message-ID: <463086.patch.6a40c2cd8e0c@nixpkgs.nixlore.dev>
In-Reply-To: <463086@nixpkgs.nixlore.dev>
References: <463086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463086/commits/6a40c2cd8e0c50b01f1841183740e0cb61522db0
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Produced with: `./update.py update --version 39` (retaining
`postFetch`).
---
 pkgs/development/tools/electron/info.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index a4207b8025f3..37a9940959fe 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -2712,10 +2712,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-uQHUCB+BLguP7GjP+iws5gowFpwYKHa/lIqxCVFM76g=",
+                    "hash": "sha256-luU9sy1y2RJirMfq3ixHACXRlY9H6CtoCoefs9S4ofc=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v39.2.0"
+                    "tag": "v39.2.2"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -4001,6 +4001,6 @@
         "electron_yarn_hash": "19mpwfjb85d9kw1awiymj47h06rjk6vxqcgfajh612cgwkbz4m6f",
         "modules": "140",
         "node": "22.21.1",
-        "version": "39.2.0"
+        "version": "39.2.2"
     }
 }
