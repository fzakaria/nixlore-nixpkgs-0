From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] electron-source.electron_36: 36.9.4 -> 36.9.5
Date: Sat, 25 Oct 2025 12:03:39 +0000
Message-ID: <455517.patch.318167d49cd8@nixpkgs.nixlore.dev>
In-Reply-To: <455517@nixpkgs.nixlore.dev>
References: <455517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455517/commits/318167d49cd83afd2e3af5a083a31fc27e555024
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v36.9.5
- Diff: https://github.com/electron/electron/compare/refs/tags/v36.9.4...v36.9.5

(cherry picked from commit e6a7e4a4a1946c1e3fe81034a0b38332b2516ad0)
---
 pkgs/development/tools/electron/info.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 3cce8d230af4..14447b632b1f 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -56,10 +56,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-7+WcLF6RjoN+MZyo4nVr8n/PpJHbzn12VSXsv6LfwH0=",
+                    "hash": "sha256-2oJRD32zDb26fieeW+q+n/8xlF9V7GgePYhRn6QSuKs=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v36.9.4"
+                    "tag": "v36.9.5"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -1321,7 +1321,7 @@
         "electron_yarn_hash": "0hm126bl9cscs2mjb3yx2yr4b22agqp9r0c5kv25r3lvc020r9pk",
         "modules": "135",
         "node": "22.19.0",
-        "version": "36.9.4"
+        "version": "36.9.5"
     },
     "37": {
         "chrome": "138.0.7204.251",
