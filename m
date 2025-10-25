From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] electron-source.electron_37: 37.6.1 -> 37.7.1
Date: Sat, 25 Oct 2025 12:03:40 +0000
Message-ID: <455517.patch.ea1bf2e8e320@nixpkgs.nixlore.dev>
In-Reply-To: <455517@nixpkgs.nixlore.dev>
References: <455517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455517/commits/ea1bf2e8e3202635435488e8beccff42387b7fc6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v37.7.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v37.6.1...v37.7.1

(cherry picked from commit 0adc0f1cd33fe1b3a391086a8858d3210c2c7684)
---
 pkgs/development/tools/electron/info.json | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 14447b632b1f..8a5fa2380914 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -1380,10 +1380,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-7b9JFee1fNw23ufv5oEHKuP/JQFDFdfryD74n2maKRY=",
+                    "hash": "sha256-gq7gu3ZhV2W02oQUtRFSAJfcCchB8zflqexllmg9GCU=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v37.6.1"
+                    "tag": "v37.7.1"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -1717,10 +1717,10 @@
             },
             "src/third_party/electron_node": {
                 "args": {
-                    "hash": "sha256-UiyMCw/ci9btcROpq6pJd5ur92hJzfRLjn6Bl2k7mcY=",
+                    "hash": "sha256-mguNvnynyvdqpk3JEgmKTI1vMRMeiD1jICsK6gqkvLQ=",
                     "owner": "nodejs",
                     "repo": "node",
-                    "tag": "v22.19.0"
+                    "tag": "v22.20.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -2652,8 +2652,8 @@
         },
         "electron_yarn_hash": "0hm126bl9cscs2mjb3yx2yr4b22agqp9r0c5kv25r3lvc020r9pk",
         "modules": "136",
-        "node": "22.19.0",
-        "version": "37.6.1"
+        "node": "22.20.0",
+        "version": "37.7.1"
     },
     "38": {
         "chrome": "140.0.7339.133",
