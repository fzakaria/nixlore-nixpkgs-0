From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] electron-source.electron_37: 37.6.0 -> 37.6.1
Date: Wed, 08 Oct 2025 09:15:02 +0000
Message-ID: <449833.patch.b6d18bd3f075@nixpkgs.nixlore.dev>
In-Reply-To: <449833@nixpkgs.nixlore.dev>
References: <449833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449833/commits/b6d18bd3f075665175492a7fd4461eab05ba4b3a
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v37.6.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v37.6.0...v37.6.1
---
 pkgs/development/tools/electron/info.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 864cac26f8dd..9c64a514e6df 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -1380,10 +1380,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-bmXyAQGG2oORXDALL5sV6ZLtrpZls4PzBOD0vQINcsg=",
+                    "hash": "sha256-7b9JFee1fNw23ufv5oEHKuP/JQFDFdfryD74n2maKRY=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v37.6.0"
+                    "tag": "v37.6.1"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -2653,7 +2653,7 @@
         "electron_yarn_hash": "0hm126bl9cscs2mjb3yx2yr4b22agqp9r0c5kv25r3lvc020r9pk",
         "modules": "136",
         "node": "22.19.0",
-        "version": "37.6.0"
+        "version": "37.6.1"
     },
     "38": {
         "chrome": "140.0.7339.133",
